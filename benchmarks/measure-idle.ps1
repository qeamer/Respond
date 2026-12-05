param(
  [Parameter(Mandatory)][ValidateSet('Respond','TeamSpeak6')] [string]$Client,
  [Parameter(Mandatory)][string]$Executable
)
$ErrorActionPreference = 'Stop'
$binary = Get-Item -LiteralPath $Executable
if (Get-Process -Name $binary.BaseName -ErrorAction SilentlyContinue) { throw "Close other $Client instances before starting." }
$profileDir = New-Item -ItemType Directory -Path (Join-Path $env:TEMP ("voice-idle-" + [guid]::NewGuid()))
$start = [Diagnostics.ProcessStartInfo]::new($binary.FullName)
$start.UseShellExecute = $false
$start.WorkingDirectory = $profileDir.FullName
$start.EnvironmentVariables['APPDATA'] = $profileDir.FullName
$start.EnvironmentVariables['LOCALAPPDATA'] = $profileDir.FullName
$start.WindowStyle = [Diagnostics.ProcessWindowStyle]::Hidden
if ($Client -eq 'Respond') {
  $start.EnvironmentVariables['WEBVIEW2_USER_DATA_FOLDER'] = Join-Path $profileDir 'webview'
  $start.EnvironmentVariables['RESPOND_DESKTOP_ADDR'] = '127.0.0.1:28477'
} else {
  $start.Arguments = '--user-data-dir="' + $profileDir.FullName + '"'
}
$app = [Diagnostics.Process]::Start($start)
try {
  Start-Sleep -Seconds 12
  $clock = [Diagnostics.Stopwatch]::StartNew()
  $samples = @()
  $previous = @{}
  do {
    if ($app.HasExited) { throw 'The requested client exited during sampling.' }
    $tree = Get-CimInstance Win32_Process -Property Name,ProcessId,ParentProcessId
    $ids = @($app.Id)
    do {
      $more = @($tree | Where-Object { $_.ParentProcessId -in $ids -and $_.ProcessId -notin $ids } | ForEach-Object ProcessId)
      $ids += $more
    } while ($more.Count)
    if ($Client -eq 'Respond' -and !($tree | Where-Object { $_.ProcessId -in $ids -and $_.Name -eq 'msedgewebview2.exe' })) { throw 'Missing WebView2 process.' }
    $counts = @(Get-CimInstance Win32_PerfRawData_PerfProc_Process -Property IDProcess,WorkingSetPrivate,PercentProcessorTime | Where-Object { $_.IDProcess -in $ids })
    $current = @{}
    $cpuTicks = 0.0
    foreach ($proc in $counts) {
      $key = [string]$proc.IDProcess
      $current[$key] = [double]$proc.PercentProcessorTime
      if ($previous.ContainsKey($key)) { $cpuTicks += [Math]::Max(0, $current[$key] - $previous[$key]) }
    }
    $previous = $current
    $samples += [pscustomobject]@{seconds=$clock.Elapsed.TotalSeconds; privateBytes=($counts|Measure-Object WorkingSetPrivate -Sum).Sum; cpuTicks=$cpuTicks; processes=$counts.Count}
    if ($samples[-1].seconds - $samples[0].seconds -ge 30) { break }
    Start-Sleep -Milliseconds 950
  } while ($true)
  $elapsed = $samples[-1].seconds - $samples[0].seconds
  $mem = $samples | Measure-Object privateBytes -Average -Maximum
  [pscustomobject]@{client=$Client;fileVersion=$binary.VersionInfo.FileVersion;logicalProcessors=[Environment]::ProcessorCount;seconds=$elapsed;meanMB=$mem.Average/1e6;peakMB=$mem.Maximum/1e6;meanCpuPercent=100*($samples|Measure-Object cpuTicks -Sum).Sum/1e7/$elapsed/[Environment]::ProcessorCount;samples=$samples} | ConvertTo-Json -Depth 4
} finally {
  if (!$app.HasExited) { $app.Kill($true); $app.WaitForExit() }
}
