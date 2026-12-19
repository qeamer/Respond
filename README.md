<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/respond-hero.png">
  <img src="assets/respond-hero-light.png" alt="Respond+ voice chat for gaming and meetings, in Mini, Standard and Plus modes.">
</picture>

Join a group with its server address or invitation. On Windows, switch between Mini, Standard and Plus during a call. To run your own group, [set up a Linux node](HOSTING.md).

[What's new](CHANGELOG.md) · [Host a server](HOSTING.md) · [Roadmap](ROADMAP.md) · [Benchmarks](benchmarks/README.md)

<a name="downloads"></a>

## ![Downloads](assets/section-titles/downloads.svg)

**Respond 0.5.80**

<a href="https://github.com/qeamer/Respond/releases/download/v0.5.80/Respond-Setup-0.5.80.exe"><img src="assets/download-windows.svg" width="238" alt="Download Respond 0.5.80 for Windows x64"></a> <a href="https://github.com/qeamer/Respond/releases/download/v0.5.80/respond-node-0.5.80-linux-amd64"><img src="assets/download-node.svg" width="238" alt="Download Respond 0.5.80 Linux server-node for x64"></a>

<a href="https://github.com/qeamer/Respond/releases/download/v0.5.80/respond-0.5.80-1-x86_64.pkg.tar.gz"><img src="assets/download-arch.svg" width="238" alt="Download · Arch Linux"></a> <a href="https://github.com/qeamer/Respond/releases/download/v0.5.80/respond-test_0.5.80-1_amd64.deb"><img src="assets/download-ubuntu.svg" width="238" alt="Download · Ubuntu"></a>

<a href="https://github.com/qeamer/Respond/releases/download/v0.5.80/Respond-Android-0.5.80.apk"><img src="assets/download-android.svg" width="238" alt="Download · Android"></a> <a href="IOS.md"><img src="assets/download-ios.svg" width="238" alt="Install guide · iPhone / iOS"></a>

- **Windows x64** · The 44.16 MB installer is unsigned. Windows may show an unknown-publisher warning.
- **Linux x64** · Arch and Ubuntu open Respond in your browser. Choose the standalone node for a dedicated server. [Linux setup](HOSTING.md)
- **Mobile** · Android opens your server in the browser. On iPhone, [add Respond to your Home Screen](IOS.md). Microphone access and background calls depend on the browser and device.

**Hosting your own server?** Use node 0.5.79 or later for camera and screen sharing with current Windows clients.

[Release notes and checksums](https://github.com/qeamer/Respond/releases/tag/v0.5.80)

<a name="inside-respond"></a>

## ![Inside Respond](assets/section-titles/inside-respond.svg)

<table>
  <tr><th>Mini</th><th>Standard</th><th>Plus</th></tr>
  <tr>
    <td valign="top"><a href="assets/mini-icons.png"><img src="assets/mini-icons.png" width="196" alt="Windows Mini at four display scales, showing mute and speaking states"></a></td>
    <td valign="top"><a href="assets/standard.png"><img src="assets/standard.png" width="180" alt="Standard with voice channels and chat"></a></td>
    <td valign="top"><a href="assets/plus.png"><img src="assets/plus.png" width="410" alt="Plus with channel chat and a meeting poll"></a></td>
  </tr>
</table>

The screenshots show example sessions. Select an image to enlarge it.

On Windows, press **F9** to step down to Mini and **F10** to return to Standard. The compact bar keeps the same call open. Click the **R** to switch servers or disconnect. Use the microphone to mute and the arrows to expand.

<p align="center">
  <img src="assets/focused-voice.png" width="460" alt="Ro+ · Focused Voice">
</p>

## Features and specifications

![Respond features including native Windows Mini, Ro+ M1 and screen sharing.](assets/overview.svg)

| Feature | What to expect |
| :--- | :--- |
| Windows voice | Native audio in all three modes. Mini closes WebView2. Standard and Plus use it for the interface, camera and screen sharing. |
| Screen sharing | 2560 × 1440 by default. Choose 1920 × 1080, 3840 × 2160 or Source to keep the original size. Capture targets 30 FPS. Actual resolution and frame rate depend on the source, device and connection. |
| Voice input | Push-to-talk or voice activation. Ro+ filters microphone noise before Opus encoding. |
| Hosting | Linux x64 node with SQLite storage. [Ports and setup](HOSTING.md) |

### Windows resource use

**Per client, Respond 0.5.80.** Two installed clients shared one local voice channel. Idle means connected with push-to-talk released. Call means both microphones used voice activation at a low threshold.

| Mode | Idle CPU | Idle RAM | Call CPU | Call RAM |
| :--- | ---: | ---: | ---: | ---: |
| Mini | 0.14% | 9.1 MiB | 0.31% | 9.0 MiB |
| Standard | 0.15% | 139.4 MiB | 0.33% | 141.0 MiB |
| Plus | 0.18% | 137.9 MiB | 0.32% | 139.5 MiB |

Includes all client processes, including WebView2 where used. CPU is a share of the whole PC. RAM counts private resident memory. No game, camera or screen sharing. [Test setup and individual results](benchmarks/README.md#windows-voice-0580)

**Server footprint.** The Linux node averaged 4.34 MiB and 0.078% of one CPU core in a [separate idle test on 0.5.74](benchmarks/README.md#074-idle-node).

<a name="microphone"></a>

### ![Microphone](assets/section-titles/microphone.svg)

On Windows, select your microphone and speakers separately under **Settings → Audio**. Leave either on the Windows default to use the corresponding system device.

<a name="encrypted-private-messages"></a>

### ![Encrypted private messages](assets/section-titles/encrypted-private-messages.svg)

Click an online nickname to send an encrypted message. Respond handles the key exchange for you.

<a name="keyboard-shortcuts"></a>

### ![Keyboard shortcuts](assets/section-titles/keyboard-shortcuts.svg)

| Shortcut | What it does |
| :--- | :--- |
| Hold <kbd>+</kbd> and tap <kbd>M</kbd> | Toggle microphone mute |
| Tap <kbd>+</kbd> | Raise volume by 5 points |
| Hold <kbd>+</kbd> and tap <kbd>−</kbd> | Lower volume by 5 points |

These Windows shortcuts pause while you type in chat. Change them under **Settings → General → Keyboard shortcuts**.

[Privacy](PRIVACY.md) · [Third-party notices](Third-party-notices.txt) · [Contact Kent Nygjerdet](mailto:qeamer@gmail.com)
