<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/respond-hero.png">
  <img src="assets/respond-hero-light.png" alt="Respond+. Zero bloat, Pure voice. VoIP for gaming and business. Mini, Standard and Plus." width="100%">
</picture>

Keep voice controls in a slim bar with Mini. Open Standard for voice channels, webcam, chat and screen sharing. Plus adds meeting tools for tasks, polls and decisions.

**[Download Respond](#downloads)**　·　[Changelog](CHANGELOG.md)　·　[Roadmap](ROADMAP.md)

### *Inside Respond*

<table>
<tr>
<td valign="top"><strong>Standard</strong><br>
<a href="assets/standard.png"><img src="assets/standard.png" width="210" alt="Open the full Standard window with voice channels and chat"></a></td>
<td valign="top"><strong>Mini</strong><br>Lightweight voice for gaming<br>
<a href="assets/mini-3x.png"><img src="assets/mini-3x.png" width="238" alt="Open the compact Game.1 voice strip"></a>
<br><br><strong>Plus</strong><br>
<a href="assets/plus.png"><img src="assets/plus.png" width="574" alt="Open the full Plus window with the team poll"></a></td>
</tr>
</table>



<img src="assets/focused-voice.png" width="240" alt="Ro+ · Focused Voice">

**Ro+ is the noise-reduction engine inside Respond.** I spent months developing and listening to it, with one question in mind: can you hear the person clearly when the room gets noisy? Ro+ reduces background sound on the speaker’s device before Opus encodes the audio for the call. I listen for the small sounds at the start and end of words, especially *t* and *k*, when tuning how much noise to remove.

### *A small footprint*

| 0.5.0 Windows download | Average RAM | Average CPU |
| --- | --- | --- |
| **10.01 MB** | **146.8 MB** | **0.018%** |

Respond 0.5 at the sign-in screen for 31 seconds on a 28-thread Windows PC, including WebView2. Peak RAM was **147.0 MB**. The Windows 0.5.23 installer is 9,677,709 bytes (9.68 MB or 9.23 MiB).

In a separate paired test on this PC, the Windows release candidate averaged **147.4 MB** and TeamSpeak 6 averaged **353.9 MB**. That is **58% less RAM at disconnected startup**. Both clients used fresh profiles, with voice and video off. Game FPS, call latency and noise reduction have separate tests. [Method, samples and limitations](benchmarks/README.md)

### *Hosting on 1 GB of RAM*

Our Helsinki node runs on a Hetzner CPX02 with 1 vCPU and 1 GB of RAM. During a 30-second idle test, the Respond service averaged **8.6 MB of memory** and **0.014% of one vCPU**. [Server measurement details](benchmarks/README.md#helsinki-dedicated-server)

**64-bot stress test.** On a separate test node, 64 simulated users switched channels, sent channel and private messages, pinned notes and exchanged pokes. Across 74 rounds in 5 minutes and 3 seconds, the bots received all **81,792 expected event deliveries**, with zero unexpected deliveries. This run measured messaging and channel activity. Voice and video capacity require separate tests.

### *Microphone and playback*

<img src="assets/keyboard-shortcuts.png" width="780" alt="Hold + and press M to mute your mic. Tap + to raise volume by five points. Hold + and press − to lower it by five points.">

In chat, these keys type normally. Find Windows shortcuts under **Settings → General → Keyboard shortcuts**.

## *Downloads*

<p>
<a href="https://github.com/qeamer/Respond/releases/download/v0.5.23/Respond-Setup-0.5.23.exe"><img src="assets/windows.svg" width="320" alt="Download Windows x64 installer"></a>
<a href="https://github.com/qeamer/Respond/releases/download/v0.5.0/respond-test_0.5.0-1_amd64.deb"><img src="assets/ubuntu.svg" width="320" alt="Download Ubuntu amd64 browser client"></a><br>
<a href="https://github.com/qeamer/Respond/releases/download/v0.5.23/respond-node-0.5.23-linux-amd64"><img src="assets/server.svg" width="320" alt="Download dedicated Linux amd64 server"></a>
<a href="https://github.com/qeamer/Respond/releases/download/v0.5.0/Respond-Android-0.5.0.apk"><img src="assets/android.svg" width="320" alt="Download Android preview launcher"></a>
<br><a href="https://github.com/qeamer/Respond/releases/download/v0.5.23/respond-0.5.23-1-x86_64.pkg.tar.gz"><img src="assets/arch.svg" width="320" alt="Download Arch Linux x86-64 package"></a>
</p>

**Join a call.** Choose **Join server**, enter your host’s address, then pick a nickname.

**Windows** runs the desktop app. The installer is unsigned, so Windows may show an unknown-publisher warning.

**Ubuntu and Arch** open Respond in your browser. On Arch, run these commands from your download folder, then open **Respond** from the app menu.

```sh
sudo pacman -S --needed curl xdg-utils
sudo pacman -U ./respond-0.5.23-1-x86_64.pkg.tar.gz
```

**Mobile preview.** On Android, the launcher opens your host’s HTTPS address. On iPhone, open that address in Safari and tap **Share → Add to Home Screen → Add**. Mobile calls are still being tested. [iPhone setup guide](https://support.apple.com/guide/iphone/iphea86e5236/ios)

**Hosting your own server?** The Arch package includes `respond-node`. Ubuntu users can use the dedicated server download above. [Server setup guide](HOSTING.md)

[Release notes and checksums](https://github.com/qeamer/Respond/releases/tag/v0.5.23) · [0.5.0 checksums](https://github.com/qeamer/Respond/releases/download/v0.5.0/SHA256SUMS.txt) · [Third-party notices](https://github.com/qeamer/Respond/releases/download/v0.5.0/Third-party-notices.txt)

[Privacy and server operators](PRIVACY.md) · **Support** · Kent Nygjerdet · [qeamer@gmail.com](mailto:qeamer@gmail.com)
