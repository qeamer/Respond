<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/respond-hero.png">
  <img src="assets/respond-hero-light.png" alt="Respond+ voice chat for gaming and meetings, in Mini, Standard and Plus modes.">
</picture>

Keep voice controls in a slim bar with Mini. Open Standard for voice channels, webcam, chat and screen sharing. Plus adds meeting tools for tasks, polls and decisions.

**[Download Respond](#downloads)**　·　[Changelog](CHANGELOG.md)　·　[Roadmap](ROADMAP.md)

## Inside Respond

<table>
  <tr><th>Mini</th><th>Standard</th><th>Plus</th></tr>
  <tr>
    <td valign="top"><a href="assets/mini-3x.png"><img src="assets/mini-3x.png" width="210" alt="Mini voice bar"></a></td>
    <td valign="top"><a href="assets/standard.png"><img src="assets/standard.png" width="180" alt="Standard with voice channels and chat"></a></td>
    <td valign="top"><a href="assets/plus.png"><img src="assets/plus.png" width="410" alt="Plus with channel chat and a meeting poll"></a></td>
  </tr>
</table>

<img src="assets/focused-voice.png" width="240" alt="Ro+ · Focused Voice">

**Ro+ is the noise-reduction engine inside Respond.** I spent months developing and listening to it, with one question in mind: can you hear the person clearly when the room gets noisy? Ro+ reduces background sound on the speaker’s device before Opus encodes the audio for the call. I listen for the small sounds at the start and end of words, especially *t* and *k*, when tuning how much noise to remove.

Ro+ development support: Ingvar Sivle.

### A small footprint

The Windows installer is **9.86 MB**. In our 5 December test, Respond averaged **147 MB of RAM** and **0.018% CPU** at sign-in. The idle server-node used **8.6 MB of RAM** on a 1 GB server. [Benchmarks](benchmarks/README.md)

### Microphone

Respond remembers your mic. **Automatic** prefers recognized headsets, then audio interfaces, then the Windows default. Choose a mic under **Settings → Audio**.

<img src="assets/keyboard-shortcuts.png" width="780" alt="Hold + and press M to mute your mic. Tap + to raise volume by five points. Hold + and press − to lower it by five points.">

In chat, these keys type normally. Find Windows shortcuts under **Settings → General → Keyboard shortcuts**.

## Downloads

**Current · 0.5.48**

<a href="https://github.com/qeamer/Respond/releases/download/v0.5.48/Respond-Setup-0.5.48.exe"><img src="assets/download-windows.svg" width="238" alt="Download Respond 0.5.48 for Windows x64"></a> <a href="https://github.com/qeamer/Respond/releases/download/v0.5.48/respond-node-0.5.48-linux-amd64"><img src="assets/download-node.svg" width="238" alt="Download Respond 0.5.48 Linux server-node for x64"></a>

<a href="https://github.com/qeamer/Respond/releases/download/v0.5.48/respond-0.5.48-1-x86_64.pkg.tar.gz"><img src="assets/download-arch.svg" width="238" alt="Download · Arch Linux"></a> <a href="https://github.com/qeamer/Respond/releases/download/v0.5.48/respond-test_0.5.48-1_amd64.deb"><img src="assets/download-ubuntu.svg" width="238" alt="Download · Ubuntu"></a>

<a href="https://github.com/qeamer/Respond/releases/download/v0.5.48/Respond-Android-0.5.48.apk"><img src="assets/download-android.svg" width="238" alt="Download · Android"></a> <a href="IOS.md"><img src="assets/download-ios.svg" width="238" alt="Install guide · iPhone / iOS"></a>

**Previous · 0.5.47**

<a href="https://github.com/qeamer/Respond/releases/download/v0.5.47/Respond-Setup-0.5.47.exe"><img src="assets/download-windows.svg" width="238" alt="Download Respond 0.5.47 for Windows x64"></a> <a href="https://github.com/qeamer/Respond/releases/download/v0.5.47/respond-node-0.5.47-linux-amd64"><img src="assets/download-node.svg" width="238" alt="Download Respond 0.5.47 Linux server-node for x64"></a>

<a href="https://github.com/qeamer/Respond/releases/download/v0.5.47/respond-0.5.47-1-x86_64.pkg.tar.gz"><img src="assets/download-arch.svg" width="238" alt="Download · Arch Linux"></a> <a href="https://github.com/qeamer/Respond/releases/download/v0.5.47/respond-test_0.5.47-1_amd64.deb"><img src="assets/download-ubuntu.svg" width="238" alt="Download · Ubuntu"></a>

<a href="https://github.com/qeamer/Respond/releases/download/v0.5.47/Respond-Android-0.5.47.apk"><img src="assets/download-android.svg" width="238" alt="Download · Android"></a>

The Windows installer is unsigned, so Windows may show an unknown-publisher warning. To host your own node, follow the [server setup guide](HOSTING.md).

Arch and Ubuntu include the x64 node and a browser launcher. In your download folder, run `sudo pacman -U ./respond-0.5.48-1-x86_64.pkg.tar.gz` on Arch or `sudo apt install ./respond-test_0.5.48-1_amd64.deb` on Ubuntu. Open Respond from the desktop app menu.

The Android APK opens your server’s HTTPS address in your browser. On iPhone, add the web app to your Home Screen. Mobile call testing is still in progress.

## Keep your nickname

On your own PC, select **Remember me on this PC** to keep your nickname after a restart.

- **Before reinstalling**, go to **Settings → General → Create recovery code**. Save the file somewhere private you can access afterward.
- **After reinstalling**, enter the same server and nickname. Choose **Recover nickname / use link code**, paste the code, then save a new one for next time.

[Release notes and checksums](https://github.com/qeamer/Respond/releases/tag/v0.5.48) · [Third-party notices](Third-party-notices.txt)

[Privacy and server operators](PRIVACY.md) · **Support** · Kent Nygjerdet · [qeamer@gmail.com](mailto:qeamer@gmail.com)
