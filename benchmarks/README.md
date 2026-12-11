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

The Respond systemd service averaged 8.55 MB of cgroup memory (8.65 MB peak) across 31 samples taken one second apart. CPU time from the cgroup increased by about 4.25 ms over 30.01 seconds of wall time, or 0.014% of one vCPU. Memory uses decimal MB. The service figures exclude the rest of the VM. The health endpoint reported zero connected users at the start and end.
### Three concurrent screen shares on Helsinki

11 December 2026 · Respond 0.5.40 · production node, one vCPU. Three Edge clients on one PC and one internet connection joined the same room. Two existing connections remained on the node. Each test client sent synthetic audio with push-to-talk held and Ro+ off. In the second phase each also sent a moving 1280 × 720 canvas at a target of 15 fps.

| Server or receiver measurement | Three voice senders | Three voice and screen senders |
| --- | ---: | ---: |
| Measurement window | 25 s | 60 s |
| Respond process CPU, mean / peak | 6.88% / 8.00% | 18.42% / 22.99% |
| Respond process peak resident memory | 35.69 MiB | 60.27 MiB |
| Lowest available memory on the VM | 681.6 MiB | 647.0 MiB |
| Receiver-reported RTP packet loss / packets received | 0 / 15,322 | 0 / 120,311 |

Each client received measurable decoded audio from both peers. All six incoming video streams decoded 911 frames apiece across the screen-sharing measurement window, about 15 fps. In a separate 25-second sample during that phase, the VM averaged 19.2% CPU and its interface averaged 7.98 Mbit/s inbound and 15.49 Mbit/s outbound. The Respond service recorded no restart during the run.

Process CPU and resident memory were sampled once per second. Packet and frame counts are differences between receiver WebRTC statistics taken before and after each phase. The 720p figure describes the generated source. Receiver pixel dimensions, text readability, 1440p and 4K were not measured. Delivery across three independent residential connections remains [on the roadmap](../ROADMAP.md#next-up).


### Source screen sharing on Helsinki

11 December 2026 · 0.5.41 client code via the Helsinki production node. Two Edge clients ran on one Windows PC and one internet connection. One shared a browser tab with static text and moving rectangles. The other measured inbound video after a six-second warm-up. FPS is the number of newly decoded frames divided by elapsed time.

| Source | Received pixels | Time (s) | Decoded fps | Received Mbit/s | Lost packets |
| --- | --- | ---: | ---: | ---: | ---: |
| 1080p | 1920 × 1080 | 18.10 | 29.9 | 2.52 | 0 |
| 1440p | 2560 × 1440 | 18.08 | 29.9 | 2.51 | 0 |
| 4K | 3840 × 2160 | 18.12 | 18.9 | 1.44 | 0 |

Static 12 px and 14 px text was clear in the received crops at all three resolutions. The 10 px line remained readable with slightly softer edges. All three streams kept their source resolution. Only the first two sustained the 30 fps target within rounding to a whole frame. The [three-home test](../ROADMAP.md#next-up) will measure sustained motion, reconnects and concurrent streams.
