<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/respond-hero.png">
  <img src="assets/respond-hero-light.png" alt="Respond+ voice chat for gaming and meetings, in Mini, Standard and Plus modes.">
</picture>

Keep voice controls in a slim bar with Mini. Open Standard for voice channels, webcam, chat and screen sharing. Plus adds meeting tools for tasks, polls and decisions.

**[Download Respond](#downloads)**　·　[Changelog](CHANGELOG.md)　·　[Roadmap](ROADMAP.md)

<a name="inside-respond"></a>

## ![Inside Respond](assets/section-titles/inside-respond.svg)

<table>
  <tr><th>Mini</th><th>Standard</th><th>Plus</th></tr>
  <tr>
    <td valign="top"><a href="assets/mini-3x.png"><img src="assets/mini-3x.png" width="210" alt="Mini voice bar"></a></td>
    <td valign="top"><a href="assets/standard.png"><img src="assets/standard.png" width="180" alt="Standard with voice channels and chat"></a></td>
    <td valign="top"><a href="assets/plus.png"><img src="assets/plus.png" width="410" alt="Plus with channel chat and a meeting poll"></a></td>
  </tr>
</table>

<p align="center">
  <img src="assets/focused-voice.png" width="460" alt="Ro+ · Focused Voice">
</p>

<a name="ro-keep-your-voice-clear"></a>

### ![Ro+ · Keep your voice clear](assets/section-titles/ro-keep-your-voice-clear.svg)

I built Ro+ for Respond to cut noise before Opus encodes your voice. I want quiet words and consonants to come through clearly, with as little delay as possible. In our listening tests, Ro+ cuts mechanical keyboard clicks especially well between words. I'm working on clicks during speech, coughs, sniffing and room echo.

*Developed by Kent Nygjerdet. Kent and Ingvar Sivle tested Ro+ with their own recordings, listening for keyboard clicks during speech and checking that quiet word endings still came through.*

<a name="a-small-footprint"></a>

### ![A small footprint](assets/section-titles/a-small-footprint.svg)

The Windows installer is **9.86 MB**. In our 5 December test, Respond averaged **147 MB of RAM** and **0.018% CPU** at sign-in. The idle server-node used **8.6 MB of RAM** on a 1 GB server. [Benchmarks](benchmarks/README.md)

<a name="microphone"></a>

### ![Microphone](assets/section-titles/microphone.svg)

Respond remembers your mic. **Automatic** prefers recognized headsets, then audio interfaces, then the Windows default. Choose a mic under **Settings → Audio**.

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

Chat keeps normal typing. Manage shortcuts under **Settings → General → Keyboard shortcuts**.

<a name="downloads"></a>

## ![Downloads](assets/section-titles/downloads.svg)

**Current · 0.5.51**

<a href="https://github.com/qeamer/Respond/releases/download/v0.5.51/Respond-Setup-0.5.51.exe"><img src="assets/download-windows.svg" width="238" alt="Download Respond 0.5.51 for Windows x64"></a> <a href="https://github.com/qeamer/Respond/releases/download/v0.5.51/respond-node-0.5.51-linux-amd64"><img src="assets/download-node.svg" width="238" alt="Download Respond 0.5.51 Linux server-node for x64"></a>

<a href="https://github.com/qeamer/Respond/releases/download/v0.5.51/respond-0.5.51-1-x86_64.pkg.tar.gz"><img src="assets/download-arch.svg" width="238" alt="Download · Arch Linux"></a> <a href="https://github.com/qeamer/Respond/releases/download/v0.5.51/respond-test_0.5.51-1_amd64.deb"><img src="assets/download-ubuntu.svg" width="238" alt="Download · Ubuntu"></a>

<a href="https://github.com/qeamer/Respond/releases/download/v0.5.51/Respond-Android-0.5.51.apk"><img src="assets/download-android.svg" width="238" alt="Download · Android"></a> <a href="IOS.md"><img src="assets/download-ios.svg" width="238" alt="Install guide · iPhone / iOS"></a>

The Windows installer is unsigned, so Windows may show an unknown-publisher warning. To host your own node, follow the [server setup guide](HOSTING.md).

Arch and Ubuntu include the x64 node and a browser launcher. In your download folder, run `sudo pacman -U ./respond-0.5.51-1-x86_64.pkg.tar.gz` on Arch or `sudo apt install ./respond-test_0.5.51-1_amd64.deb` on Ubuntu. Open Respond from the desktop app menu.

The Android APK opens your server’s HTTPS address in your browser. On iPhone, add the web app to your Home Screen. Mobile call testing is still in progress.

[Release notes and checksums](https://github.com/qeamer/Respond/releases/tag/v0.5.51) · [Third-party notices](Third-party-notices.txt)

[Privacy and server operators](PRIVACY.md) · **Support** · Kent Nygjerdet · [qeamer@gmail.com](mailto:qeamer@gmail.com)
