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
The Respond 0.5.48 Windows download is **9.86 MB**. At sign-in, version 0.5.0 averaged **147 MB of RAM** and **0.018% CPU**.

In a separate test on the same PC, Respond’s release candidate used **58% less RAM** than TeamSpeak 6 at sign-in. [Windows test results](benchmarks/README.md)

### Hosting on 1 GB of RAM
Our test server-node has **1 GB of RAM**. When idle, the Respond service averaged **8.6 MB of RAM** and **0.014% of one vCPU**. [Server-node measurements](benchmarks/README.md#dedicated-server-node)

In a separate five-minute test, **64 bots** switched channels and sent messages. All **81,792 expected updates** reached their recipients.

### Microphone and playback
Respond uses your saved microphone first. In **Automatic** mode it prefers recognized headsets such as SteelSeries Arctis and HyperX Cloud, then other headset-labelled inputs, then microphone inputs on recognized audio interfaces such as Sound Blaster and Focusrite Scarlett. If it finds no preferred input, it follows the Windows default. You can choose the microphone yourself under **Settings → Audio**.

With an analogue headset plugged into a USB sound card, Respond sees the input name the driver reports. For example, a headset on a Sound BlasterX G6 can appear as **External Mic (Sound BlasterX G6)**. Windows manages the audio driver.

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

Your nickname belongs to an account on the server-node you joined. Each server-node manages its own accounts.

1. **When you join**, use **Remember me on this PC** on your own Windows PC. After an ordinary restart, select the saved server to return with your device credential.
2. **Before you reinstall**, sign in to that server, open **Settings → General → Create recovery code**, and save the text file somewhere you will still have afterward. The file identifies the server and nickname. Creating a new code replaces the previous unused one. This requires a server-node running 0.5.39 or later.
3. **On a clean installation**, enter the same server address and nickname. Enter the current server password if required, open **Recover nickname / use link code** and paste the saved code. After you get back in, create and save a fresh code for next time.

Keep the recovery file private. A shared server password only admits you to the server. Access to a reserved nickname requires a trusted device, a valid recovery code or a link code from a signed-in browser. Email recovery is unavailable. You regain your account, role and access to retained channel messages. Encrypted private-message history stays on the device where it was stored.

[Release notes and checksums](https://github.com/qeamer/Respond/releases/tag/v0.5.48) · [Third-party notices](Third-party-notices.txt)

[Privacy and server operators](PRIVACY.md) · **Support** · Kent Nygjerdet · [qeamer@gmail.com](mailto:qeamer@gmail.com)
