<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/respond-hero.png">
  <img src="assets/respond-hero-light.png" alt="Respond+ voice chat for gaming and meetings, in Mini, Standard and Plus modes.">
</picture>

Keep voice controls in a slim bar with Mini. Open Standard for voice channels, webcam, chat and screen sharing. Plus adds meeting tools for tasks, polls and decisions.

**[Download Respond](#downloads)**　·　[Changelog](CHANGELOG.md)　·　[Roadmap](ROADMAP.md)

### *Inside Respond*

<table>
<tr>
<td valign="top"><strong>Sign in</strong><br>
<a href="assets/login.png"><img src="assets/login.png" width="216" alt="Returning to a saved server"></a><br><a href="assets/server-menu.png">Open server menu preview</a></td>
<td valign="top"><strong>Standard</strong><br>
<a href="assets/standard.png"><img src="assets/standard.png" width="210" alt="Open the full Standard window with voice channels and chat"></a></td>
<td valign="top"><strong>Mini</strong><br>Lightweight voice for gaming<br>
<a href="assets/mini-3x.png"><img src="assets/mini-3x.png" width="238" alt="Open the Mini voice controls"></a>
<br><br><strong>Plus</strong><br>
<a href="assets/plus.png"><img src="assets/plus.png" width="420" alt="Open the full Plus window with the team poll"></a></td>
</tr>
</table>



<img src="assets/focused-voice.png" width="240" alt="Ro+ · Focused Voice">

**Ro+ is the noise-reduction engine inside Respond.** I spent months developing and listening to it, with one question in mind: can you hear the person clearly when the room gets noisy? Ro+ reduces background sound on the speaker’s device before Opus encodes the audio for the call. I listen for the small sounds at the start and end of words, especially *t* and *k*, when tuning how much noise to remove.

Ro+ development support: Ingvar Sivle.

### *A small footprint*

The Respond 0.5.40 Windows download is **9.86 MB**. At sign-in, version 0.5.0 averaged **147 MB of RAM** and **0.018% CPU**.

In a separate test on the same PC, Respond’s release candidate used **58% less RAM** than TeamSpeak 6 at sign-in. [Windows test results](benchmarks/README.md)

### *Hosting on 1 GB of RAM*

Our Helsinki server has **1 GB of RAM**. When idle, Respond used **8.6 MB of RAM** and **0.014% CPU** on average. [Server test results](benchmarks/README.md#helsinki-dedicated-server)

In a separate five-minute test, **64 bots** switched channels and sent messages. All **81,792 expected updates** reached their recipients.

### *Microphone and playback*

<img src="assets/keyboard-shortcuts.png" width="780" alt="Hold + and press M to mute your mic. Tap + to raise volume by five points. Hold + and press − to lower it by five points.">

In chat, these keys type normally. Find Windows shortcuts under **Settings → General → Keyboard shortcuts**.

## *Downloads*

<p>
<a href="https://github.com/qeamer/Respond/releases/download/v0.5.40/Respond-Setup-0.5.40.exe"><img src="assets/windows.svg" width="320" alt="Download Windows x64 installer"></a>
<a href="https://github.com/qeamer/Respond/releases/download/v0.5.0/respond-test_0.5.0-1_amd64.deb"><img src="assets/ubuntu.svg" width="320" alt="Download Ubuntu amd64 browser client"></a><br>
<a href="https://github.com/qeamer/Respond/releases/download/v0.5.40/respond-node-0.5.40-linux-amd64"><img src="assets/server.svg" width="320" alt="Download dedicated Linux amd64 server"></a>
<a href="https://github.com/qeamer/Respond/releases/download/v0.5.0/Respond-Android-0.5.0.apk"><img src="assets/android.svg" width="320" alt="Download Android preview launcher"></a>
<br><a href="https://github.com/qeamer/Respond/releases/download/v0.5.23/respond-0.5.23-2-x86_64.pkg.tar.gz"><img src="assets/arch.svg" width="320" alt="Download Arch Linux x86-64 package"></a>
</p>

**Join a call.** Choose **Join server**, enter your host’s address, then pick a nickname.

**Before reinstalling Windows Respond**, connect to your server with your current nickname and open Settings. Choose **Create recovery code**, then save the text file somewhere you will keep after reinstalling. Check that the saved file contains your server, nickname and code. Use your original nickname, the current server password and the saved code to sign in again. The recovery button requires a node that supports nickname recovery (0.5.39 or later).

**Windows** runs the desktop app. The installer is unsigned, so Windows may show an unknown-publisher warning.

**Ubuntu and Arch** open Respond in your browser. On Arch, run these commands from your download folder, then open **Respond** from the app menu.

```sh
sudo pacman -S --needed curl xdg-utils
sudo pacman -U ./respond-0.5.23-2-x86_64.pkg.tar.gz
```

**Mobile preview.** On Android, the launcher opens your host’s HTTPS address. On iPhone, open that address in Safari and tap **Share → Add to Home Screen → Add**. Mobile calls are still being tested. [iPhone setup guide](https://support.apple.com/guide/iphone/iphea86e5236/ios)

**Hosting your own server?** The Arch package includes `respond-node`. Ubuntu users can use the dedicated server download above. [Server setup guide](HOSTING.md)

[Release notes and checksums](https://github.com/qeamer/Respond/releases/tag/v0.5.40) · [0.5.0 checksums](https://github.com/qeamer/Respond/releases/download/v0.5.0/SHA256SUMS.txt) · [Third-party notices](https://github.com/qeamer/Respond/releases/download/v0.5.0/Third-party-notices.txt)

[Privacy and server operators](PRIVACY.md) · **Support** · Kent Nygjerdet · [qeamer@gmail.com](mailto:qeamer@gmail.com)
