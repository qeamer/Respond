<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/respond-hero.png">
  <img src="assets/respond-hero-light.png" alt="Respond+ voice chat for gaming and meetings, in Mini, Standard and Plus modes.">
</picture>

**Voice chat for your group, on your own server.** Switch to Mini while you play, share your screen in Standard or use Plus for tasks, polls and decisions.

[What's new](CHANGELOG.md) · [Host a server](HOSTING.md) · [Roadmap](ROADMAP.md) · [Benchmarks](benchmarks/README.md)

<a name="downloads"></a>

## ![Downloads](assets/section-titles/downloads.svg)

**Respond 0.5.79**

<a href="https://github.com/qeamer/Respond/releases/download/v0.5.79/Respond-Setup-0.5.79.exe"><img src="assets/download-windows.svg" width="238" alt="Download Respond 0.5.79 for Windows x64"></a> <a href="https://github.com/qeamer/Respond/releases/download/v0.5.79/respond-node-0.5.79-linux-amd64"><img src="assets/download-node.svg" width="238" alt="Download Respond 0.5.79 Linux server-node for x64"></a>

<a href="https://github.com/qeamer/Respond/releases/download/v0.5.79/respond-0.5.79-1-x86_64.pkg.tar.gz"><img src="assets/download-arch.svg" width="238" alt="Download · Arch Linux"></a> <a href="https://github.com/qeamer/Respond/releases/download/v0.5.79/respond-test_0.5.79-1_amd64.deb"><img src="assets/download-ubuntu.svg" width="238" alt="Download · Ubuntu"></a>

<a href="https://github.com/qeamer/Respond/releases/download/v0.5.79/Respond-Android-0.5.79.apk"><img src="assets/download-android.svg" width="238" alt="Download · Android"></a> <a href="IOS.md"><img src="assets/download-ios.svg" width="238" alt="Install guide · iPhone / iOS"></a>

- **Windows x64** · The 44.15 MB installer is unsigned. Windows may show an unknown-publisher warning.
- **Linux x64** · Arch and Ubuntu open Respond in your browser. Choose the standalone node for a dedicated server. [Linux setup](HOSTING.md)
- **Mobile** · Android opens your server in the browser. On iPhone, [add Respond to your Home Screen](IOS.md). Microphone access and background calls depend on the browser and device.

[Release notes and checksums](https://github.com/qeamer/Respond/releases/tag/v0.5.79)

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

On Windows, press **F9** to step down to Mini and **F10** to return to Standard. The compact bar keeps the same call open. Click the **R** to switch servers or disconnect. Use the microphone to mute and the arrows to expand.

<p align="center">
  <img src="assets/focused-voice.png" width="460" alt="Ro+ · Focused Voice">
</p>

<a name="ro-keep-your-voice-clear"></a>

### ![Ro+ · Keep your voice clear](assets/section-titles/ro-keep-your-voice-clear.svg)

I built Ro+ to reduce noise before Opus encodes your voice. In our tests it worked especially well on mechanical keyboard clicks between words.

*Developed by Kent Nygjerdet. Kent and Ingvar Sivle use their own recordings to fine-tune how the M1 engine handles clicks during speech.*

![Respond features, including native Windows Mini, Ro+ M1 and screen sharing at 30 FPS.](assets/overview.svg)

**Server footprint.** With no users connected, the 0.5.74 Linux node averaged **4.34 MiB of memory** and **0.078% of one CPU core** in a 30-second check. [Measurement details](benchmarks/README.md#074-idle-node)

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
