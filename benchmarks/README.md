# Windows idle measurements

5 December 2026 · 28 logical processors · fresh profiles · no call, game, camera or screen share. RAM is private working set in decimal MB for each client and its descendants. CPU is averaged over the entire PC.

| Run | Mean RAM | Peak RAM | Mean CPU |
| --- | ---: | ---: | ---: |
| Respond 0.5 public Windows build | 146.8 MB | 147.0 MB | 0.018% |
| Respond shortcut-enabled candidate, paired run | 147.4 MB | 148.0 MB | 0.007% |
| TeamSpeak 6 (file version 6.0.0.0), paired run | 353.9 MB | 358.6 MB | 1.48% |

The paired run used separate launches on the same machine. The reduction was `1 − 147.4 / 353.9 = 58.35%`. For the public binary we repeated the Respond side. The paired run has retained summary values only. The [release samples](respond-0.5.json) include timestamps relative to startup sampling, memory, CPU ticks and process counts. Respond's measured executable SHA-256 was `bd8f890488da84d98333ed61aee7db9e44080a71b08b4caf408004a3f830704c`.

### Repeat the test

Use PowerShell 7 on Windows. Close any running copy of the selected client, install each client normally, and run the following separately:

```powershell
./measure-idle.ps1 -Client Respond -Executable 'C:/path/to/Respond.exe'
./measure-idle.ps1 -Client TeamSpeak6 -Executable 'C:/path/to/TeamSpeak.exe'
```

The [measurement script](measure-idle.ps1) starts a separate profile, waits 12 seconds and samples for about 30 seconds. WebView2 is included. The script requests a hidden startup window for each process. Shared memory, GPU memory and other applications are outside this metric. A connected call, different hardware or an ordinary long-running session can produce different results. Audio quality and game performance were outside this run.

## Helsinki dedicated server

6 December 2026 · Hetzner CPX02 · 1 vCPU, 1 GB RAM, 20 GB local disk. The running Linux amd64 executable occupied 23.28 MB in file length. Database, uploads, logs and the operating system use additional space.

The Respond systemd service averaged 8.55 MB of cgroup memory (8.65 MB peak) across 31 samples taken one second apart. CPU time from the cgroup increased by about 4.25 ms over 30.01 seconds of wall time, or 0.014% of one vCPU. Memory uses decimal MB. The service figures exclude the rest of the VM. The health endpoint reported zero connected users at the start and end. A populated voice or video session needs its own measurement.