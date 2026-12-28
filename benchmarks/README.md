# Respond benchmarks

[Windows voice 0.7.10](#windows-voice-0710) · [0.5.80](#windows-voice-0580) · [Windows idle](#windows-idle) · [Dedicated server-node](#dedicated-server-node) · [Screen sharing](#source-screen-sharing) · [Voice latency](#voice-timing)

## Results at a glance

| Test | Result | Scope |
| --- | --- | --- |
| [Ro+ · Windows 0.7.8](#voice-timing) | 8 ms filter delay at 48 kHz | Native filter only |
| [4K capture · 26 Dec](#windows-capture-26-december) | 37.1–40.0 frames/s with Windows Graphics Capture | Capture only, before encoding |
| [Windows voice · 0.7.10](#windows-voice-0710) | 0.23% CPU and 11.5 MiB in Mini, 0.82% and 214.8 MiB in Standard, 1.27% and 213.6 MiB in Plus | One client in a real call, no video |
| [Windows voice · 0.5.80](#windows-voice-0580) | Mini averaged 0.31% CPU and 9.0 MiB in a call | Two local clients, no video |
| [Resolution changes · 0.5.47](#switching-resolution-during-a-share) | 1080p → 1440p → 4K → 1080p | One stream, two Edge clients |
| [Three shares · 0.5.40](#three-concurrent-screen-shares) | 18.42% mean server CPU and 60.27 MiB peak RSS | One vCPU, synthetic 720p sources, 60 seconds |

<a name="voice-timing"></a>

## Ro+ and voice latency

**Respond+ 0.7.8 · 27 December 2026.** These measurements compare the timing of a filter with the timing of packets. Neither number tells you how long it takes someone to hear a word.

| Component | Result at 48 kHz | What the number means |
| --- | ---: | --- |
| Native Windows Ro+ M1 | 384 samples · **8.00 ms** | Delay between an input impulse and its filtered output |
| Browser Ro+ M1 | 384 samples · **8.00 ms** | Seven impulses at different positions in 128-sample blocks. Strength 0.55, click reduction enabled. This isolates the filter from the browser and sound devices. |
| Native Windows Opus | 480 samples · **10 ms** | Audio in each mono packet at a target of 64 kbit/s |

<a name="low-microphone-latency"></a>

### Low microphone latency

**27 December 2026.** One Antlion USB microphone was opened twice at the same time on one Windows PC, with and without the effects Windows adds. Both streams heard the same person speaking during a call. The test program compared arrival times in short sections of speech. Nothing was recorded to disk.

| Measurement | Run 1 · 40 s | Run 2 · 25 s |
| --- | ---: | ---: |
| Earlier without Windows effects, median | **30.01 ms** | **30.00 ms** |
| Matching sections of speech | 36 of 36 | 21 of 21 |
| Noise in pauses before Ro+, with / without effects | −67.3 / −43.4 dBFS | −62.5 / −45.0 dBFS |
| Noise in pauses after Ro+, with / without effects | −73.9 / −75.6 dBFS | −62.7 / −63.9 dBFS |

This covers the path into Respond on one microphone. It does not measure sound quality, echo through speakers or the delay heard by the other person. A microphone without Windows effects may gain little.

### Windows test build · six calls

**Experimental build 14, separate from the 0.7.8 release.** Six one-minute runs used a Windows PC, G6 playback and a test peer in Helsinki. The video runs added a camera, a 1440p NVENC screen share and a local preview. Each cell below is the average of one run. Round-trip network time ranged from 30.59 to 30.77 ms.

| Microphone | Estimated one-way voice delay | With camera and screen sharing |
| --- | ---: | ---: |
| Realtek | 47.6 ms | 49.8 ms |
| Sound BlasterX G6 | 55.8 ms | 52.6 ms |
| Antlion USB | 56.5 ms | 48.3 ms |

We added the estimated capture-to-send interval, half the network round trip and the time from local receipt to scheduled playback. This assumes a symmetric route and similar playback at the other end. The test peer returned silence. These estimates cannot establish physical mouth-to-ear delay, speech quality, or a benefit from enabling video. The Windows numbers do not apply to Ubuntu or other browser clients.

One video run had a **92.6 ms gap** between incoming packets, followed by nine packets within about 3.1 ms. All 6,000 packets arrived in each direction in that run. The sender logged the same two packets 9.64 ms apart. The logs cannot isolate where the delay occurred.

The G6 video run showed a different issue. The PC logged 6,000 outgoing packet attempts. The peer received 5,997 matching packets. The three missing packets were separate events. The sender recorded each attempt before the send call returned, so the logs cannot locate the loss.

### Reading a 4K desktop

Calculated for a 3840 × 2160 desktop displayed in full at 16∶9. Each row assumes a viewer whose full-screen resolution matches the stream. The last column describes a 24-pixel-high letter in the original capture.

| Stream and display | Pixels per frame | Share of 4K pixels | Letter height |
| --- | ---: | ---: | ---: |
| 1920 × 1080 | 2,073,600 | 25% | 12 px |
| 2560 × 1440 | 3,686,400 | 44.4% | 16 px |
| 3840 × 2160 | 8,294,400 | 100% | 24 px |

On a fixed display the letter occupies the same fraction of the screen at every quality setting. More source detail can improve sharpness. Zooming the source app enlarges the text for everyone. Window borders, sidebars and letterboxing reduce the available image area.

Fewer encoded pixels can reduce processing work. The 25% and 44.4% figures describe pixel counts only. We have no matched 0.7.6 measurements of CPU, GPU or bandwidth savings across these three settings.

### Windows capture 26 December

A game and other background tasks were running on one Windows PC. Each run captured the primary 3840 × 2160 display for 60 seconds after a two-second warm-up. The last column gives the longest gap observed across completed runs.

| Capture method | Runs | Captured frames/s | Worst gap |
| --- | ---: | ---: | ---: |
| Windows Graphics Capture | 3 | 37.1–40.0 | 217 ms |
| Desktop Duplication | 3 | 32.2–37.2 | 544 ms |
| Edge | 2 | 12.9–15.2 | 517 ms |

The final session was interrupted. Game scenes and background load varied. These samples exclude encoding, preview, network transport and receiver playback. They cannot establish the impact on game FPS. The 0.7.6 Windows primary-display path passed a separate local relay check with NVENC and VP8 fallback. A two-PC test under matched load is still pending.

<a name="windows-voice-0710"></a>

## Windows voice 0.7.10

28 December 2026 · Intel Core i7-14700KF · 28 logical processors · Windows 11 x64

| Mode | Call CPU | Call RAM | Peak RAM |
| :--- | ---: | ---: | ---: |
| Mini | 0.23% | 11.5 MiB | 11.8 MiB |
| Standard | 0.82% | 214.8 MiB | 216.0 MiB |
| Plus | 1.27% | 213.6 MiB | 217.3 MiB |

- **Setup** — One installed client in a real voice call. The app window stayed visible. No camera, screen share or game was in use, as set up by the tester. Speech was not scripted and network traffic was not recorded.
- **Sampling** — One 30-second interval per mode with 30 memory samples and stable process IDs, in the order Mini, Standard, Plus. CPU is user and kernel time divided by elapsed time and 28 logical processors. RAM sums unique resident memory (USS) across the client and its WebView2 processes.
- **Warm-up** — Standard and Plus are reported after at least 45 seconds in the mode. An earlier Standard interval, taken just after the window opened, averaged 1.10% and 234.2 MiB.
- **Where it goes** — The native voice process used 0.23–0.27% in every mode. In Standard and Plus most of the remaining CPU time went to the WebView2 graphics process (0.45% and 0.72%).
- **Compared with 0.5.80** — Mini used less CPU and slightly more RAM. Standard and Plus used more of both. The setups differ, so the size of the change is approximate.

## Windows voice 0.5.80

19 December 2026 · Intel Core i7-14700KF · 28 logical processors · Windows x64

| Mode | Idle CPU | Idle RAM | Call CPU | Call RAM |
| :--- | ---: | ---: | ---: | ---: |
| Mini | 0.14% | 9.1 MiB | 0.31% | 9.0 MiB |
| Standard | 0.15% | 139.4 MiB | 0.33% | 141.0 MiB |
| Plus | 0.18% | 137.9 MiB | 0.32% | 139.5 MiB |

Each cell averages two clients on the same PC. Both ran the installed 0.5.80 desktop binaries with separate profiles against a local node. The node and measurement tools are excluded.

- **Idle** — Both clients stayed in the channel with push-to-talk released. They still exchanged silence packets.
- **Call** — Both clients used the same G6 microphone with voice activation set to −75 dBFS to keep the audio path busy. Windows muted the two playback sessions to prevent feedback. No audio was saved. The traffic measurement indicates audio activity, not speech quality.
- **Sampling** — One complete interval per condition with stable process IDs. The call ran from Mini to Standard to Plus. Idle Plus was measured in a separate session with extra warm-up after WebView2 process turnover. Each mode ran for 30 seconds with 31 memory samples per client. CPU is the change in user and kernel CPU time divided by elapsed time and 28 logical processors. RAM sums unique resident memory (USS) across the client process tree. Shared pages are excluded.
- **Scope** — No camera, screen share or game. Both clients ran on one machine. These are snapshots, not rankings. Window state, warm-up and WebView2 activity can change the results. The active test used live microphone input, not a scripted conversation.

### Individual clients

| Mode | Condition | CPU A / B | RAM A / B (MiB) | Node RTP (B/s) |
| :--- | :--- | ---: | ---: | ---: |
| Mini | Idle | 0.136% / 0.141% | 8.91 / 9.28 | 3,000 |
| Mini | Call | 0.299% / 0.312% | 9.08 / 8.95 | 18,592 |
| Standard | Idle | 0.165% / 0.126% | 137.26 / 141.54 | 3,000 |
| Standard | Call | 0.314% / 0.344% | 142.00 / 140.09 | 18,621 |
| Plus | Idle | 0.190% / 0.180% | 135.94 / 139.80 | 3,000 |
| Plus | Call | 0.331% / 0.303% | 139.90 / 139.17 | 18,567 |

The last column is the mean of ten samples of the local node’s aggregate incoming RTP byte rate per interval.

<a id="074-idle-node"></a>

## 0.5.74 idle node

19 December 2026. The running Linux service averaged 4.34 MiB of cgroup memory across 31 samples taken about one second apart (peak 4.34 MiB). CPU time divided by elapsed wall time averaged 0.078% of one core. The health endpoint reported zero connected users at every sample. This measures the node service and includes the sampling requests. Desktop clients, calls and media sharing require separate measurements.

## Windows idle

5 December 2026 · 28 logical processors · fresh profiles · no call, game, camera or screen share. RAM is private working set in decimal MB for each client and its descendants. CPU is averaged over the entire PC.

| Run | Mean RAM | Peak RAM | Mean CPU |
| --- | ---: | ---: | ---: |
| Respond 0.5 public Windows build | 146.8 MB | 147.0 MB | 0.018% |
| Respond shortcut-enabled candidate, paired run | 147.4 MB | 148.0 MB | 0.007% |
| TeamSpeak 6 (file version 6.0.0.0), paired run | 353.9 MB | 358.6 MB | 1.48% |

The paired run used separate launches on the same machine. The reduction was `1 − 147.4 / 353.9 = 58.35%`. For the public binary we repeated the Respond side. The paired run has retained summary values only. The [release samples](respond-0.5.json) include timestamps relative to startup sampling, memory, CPU ticks and process counts. Respond's measured executable SHA-256 was `bd8f890488da84d98333ed61aee7db9e44080a71b08b4caf408004a3f830704c`.

### 12 December sign-in check

One fresh-profile run per Windows build on the same 28-thread PC, using the script below. No call or game was running.

| Build | Mean RAM | Peak RAM | Mean CPU |
| --- | ---: | ---: | ---: |
| Respond 0.5.49 | 146.5 MB | 146.8 MB | 0.007% |
| Respond 0.5.50 | 138.7 MB | 143.4 MB | 0.018% |
| Respond 0.5.51 | 151.6 MB | 152.0 MB | 0.007% |

These runs cover sign-in only. The TeamSpeak figures above are from 5 December. A repeat on 12 December required elevation and did not run.

### Repeat the test

Use PowerShell 7 on Windows. Close any running copy of the selected client, install each client normally, and run the following separately:

```powershell
./measure-idle.ps1 -Client Respond -Executable 'C:/path/to/Respond.exe'
./measure-idle.ps1 -Client TeamSpeak6 -Executable 'C:/path/to/TeamSpeak.exe'
```

The [measurement script](measure-idle.ps1) starts a separate profile, waits 12 seconds and samples for about 30 seconds. WebView2 is included. The script requests a hidden startup window for each process. Shared memory, GPU memory and other applications are outside this metric. A connected call, different hardware or an ordinary long-running session can produce different results. Audio quality and game performance were outside this run.

## Dedicated server-node

6 December 2026 · Hetzner CPX02 · 1 vCPU, 1 GB RAM, 20 GB local disk. The running Linux amd64 executable occupied 23.28 MB in file length. Database, uploads, logs and the operating system use additional space.

The Respond systemd service averaged 8.55 MB of cgroup memory (8.65 MB peak) across 31 samples taken one second apart. CPU time from the cgroup increased by about 4.25 ms over 30.01 seconds of wall time, or 0.014% of one vCPU. Memory uses decimal MB. The service figures exclude the rest of the VM. The health endpoint reported zero connected users at the start and end.

### Three concurrent screen shares

11 December 2026 · Respond 0.5.40 · production node, one vCPU. Three Edge clients on one PC and one internet connection joined the same room. Two existing connections remained on the node. Each test client sent synthetic audio with push-to-talk held and Ro+ off. In the second phase each also sent a moving 1280 × 720 canvas at a target of 15 fps.

| Server or receiver measurement | Three voice senders | Three voice and screen senders |
| --- | ---: | ---: |
| Measurement window | 25 s | 60 s |
| Respond process CPU, mean / peak | 6.88% / 8.00% | 18.42% / 22.99% |
| Respond process peak resident memory | 35.69 MiB | 60.27 MiB |
| Lowest available memory on the VM | 681.6 MiB | 647.0 MiB |
| Receiver-reported RTP packet loss / packets received | 0 / 15,322 | 0 / 120,311 |

Each client received measurable decoded audio from both peers. All six incoming video streams decoded 911 frames apiece across the screen-sharing measurement window, about 15 fps. In a separate 25-second sample during that phase, the VM averaged 19.2% CPU and its interface averaged 7.98 Mbit/s inbound and 15.49 Mbit/s outbound. The Respond service recorded no restart during the run.

Process CPU and resident memory were sampled once per second. Packet and frame counts are differences between receiver WebRTC statistics taken before and after each phase. The 720p figure describes the generated source. Receiver pixel dimensions, text readability, 1440p and 4K were not measured. The [planned group call](#planned-tests) covers three separate home connections.


### Switching resolution during a share

12 December 2026 · 0.5.47. Two Edge clients on one Windows PC connected through a local server-node. The sender shared a moving 4K test tab. The receiver decoded **1920 × 1080 → 2560 × 1440 → 3840 × 2160 → 1920 × 1080** on the same stream. At each step the inbound frame counter advanced and the video element matched the decoded frame dimensions. With a 1080p source the menu disabled 1440p and 4K. With a 1440p source it disabled 4K.

### Source screen sharing

11 December 2026 · 0.5.41 client code via the production server-node. Two Edge clients ran on one Windows PC and one internet connection. One shared a browser tab with static text and moving rectangles. The other measured inbound video after a six-second warm-up. FPS is the number of newly decoded frames divided by elapsed time.

| Source | Received pixels | Time (s) | Decoded fps | Received Mbit/s | Lost packets |
| --- | --- | ---: | ---: | ---: | ---: |
| 1080p | 1920 × 1080 | 18.10 | 29.9 | 2.52 | 0 |
| 1440p | 2560 × 1440 | 18.08 | 29.9 | 2.51 | 0 |
| 4K | 3840 × 2160 | 18.12 | 18.9 | 1.44 | 0 |

Static 12 px and 14 px text was clear in the received crops at all three resolutions. The 10 px line remained readable with slightly softer edges. All three streams kept their source resolution. Only the first two sustained the 30 fps target within rounding to a whole frame. The [three-home test](#planned-tests) will measure sustained motion, reconnects and concurrent streams.

## Microphone to headset

11 December 2026 · One Windows PC, Sound BlasterX G6, wired headset, two Edge clients and a local Respond 0.5.41 server-node. Push-to-talk was held open with Ro+ M1 at 8 ms. The microphone next to the earcup picked up the original tone and the frequency-marked return after receiver playback. Both were timed on the same recording clock.

| What was measured | Result |
| --- | --- |
| Physical microphone to receiver earcup, idle | **189.92 ms median** across 11 tones (189.92–190.23 ms) |
| Same path with an extra 80 ms inserted at the receiver | **269.92 ms median** across five tones |
| WebRTC receive buffer over the physical run | **30.56 ms** mean, zero reported lost RTP packets |

In six separate local calls using recorded speech, the mean receive buffer was **37.32–37.36 ms**. Changing the WebRTC buffer hint or requesting a shorter audio output buffer produced no practical reduction. No packets were lost and no audio samples required concealment in those runs. The largest difference in level at the tested word onsets was 0.15 dB compared with the baseline.

These idle results cover one PC and its local audio path. The next comparison measures game load and the network route separately. [Upcoming voice test](#planned-tests)

### Local audio experiments · 12 December

These are prototypes. The 0.5.53 release keeps the existing voice path.

- **Playback.** On one Windows PC with a wired G6 headset, the three-packet receiver measured 156.27 ms from microphone to earcup. The regular path measured 181.88 ms in that run. We used test tones with the game closed.
- **Sending.** With the same filtered recordings sent to five local receivers, 10 ms low-delay Opus at 96 kbit/s delivered samples 3.99 ms earlier on average than the browser. The median difference was zero. This test stopped at packet arrival. The two savings cannot be added together.
- **Clicks.** In the final run, the estimated click energy during speech rose by 0.74 dB for keyboards and 1.12 dB for mice. We compared opposite-polarity mixes across 12 pairs per group at matched voice levels in the 3–12 kHz band. We also measured the full voice and click together over the same 44 ms in each positive-polarity mix. After matching the voice level, the median absolute change was 0.08 dB for keyboards and 0.06 dB for mice. These measurements alone cannot tell us whether someone hears the difference.

### Network ping to the server-node

11 December 2026 · A Windows PC sent two short sets of ICMP probes to the production server-node. In the first set, 11 of 12 probes returned, with a median of 19 ms. In the repeat, all 30 returned, with a median of **19 ms**, a 95th percentile of **20 ms** and a maximum of **25 ms**. These figures describe one connection at one point in time. A call on three home networks will measure its actual WebRTC routes and media packet loss separately.

## Planned tests

- **Call comparisons.** Use the same microphone, network route where possible, playback level and background game audio. Measure microphone-to-headset delay, then compare how many words listeners understand without knowing which app they hear.

- **Voice and mode changes.** On two Windows clients, have one person speak while switching between Standard and Mini. Ask the listener to note any click or missing word. Then have the listener mute and unmute their own mic with **+M** while the other person keeps talking.
- **Group screen sharing.** Have three people on different home networks share for ten minutes. Read small text, watch motion, reconnect one client and adjust each share’s volume while someone speaks.
- **Gaming.** Repeat the same scene with Respond closed, then in Mini, Standard and Plus. Record FPS, CPU and GPU use. Repeat the microphone-to-headset delay measurement under load and compare calls across home connections.
- **Ro+ audio.** Compare the same speech with Ro+ on and off. Listen for typing during speech, room echo on a desk mic and quiet word endings.
- **Other platforms.** Make a call on Linux, iPhone and Android. On each phone, try push-to-talk and lock the screen during the call.
- **Recovery.** Reinstall Respond on Windows, then try a move to another PC. Use the saved recovery file and check the nickname, role and chat history. Separately, interrupt an update download and restore a server-node backup on a fresh install.
