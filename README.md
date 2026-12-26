<picture>
  <source media="(max-width: 767px)" srcset="assets/mobile/hero.svg">
  <source media="(prefers-color-scheme: dark)" srcset="assets/respond-hero.png">
  <img src="assets/respond-hero-light.png" alt="Respond+ voice chat for gaming and meetings, in Mini, Standard and Plus modes.">
</picture>

**Voice chat for games and meetings.** Join with an invite or host your own server. The app speaks English, Norwegian, Swedish, Danish, German, French, Spanish and Dutch.

[What's new](CHANGELOG.md) · [Host a server](HOSTING.md) · [Roadmap](ROADMAP.md) · [Benchmarks](benchmarks/README.md)

<a name="downloads"></a>

## ![Downloads](assets/section-titles/downloads.svg)

**Windows, Ubuntu, Arch, Android and server 0.7.8**

<a href="https://github.com/qeamer/Respond/releases/download/v0.7.8/Respond-Setup-0.7.8.exe"><img src="assets/download-windows.svg" width="238" alt="Download Respond 0.7.8 for Windows x64"></a> <a href="https://github.com/qeamer/Respond/releases/download/v0.7.8/respond-node-0.7.8-linux-amd64"><img src="assets/download-node.svg" width="238" alt="Download Respond 0.7.8 Linux server-node for x64"></a>

<a href="https://github.com/qeamer/Respond/releases/download/v0.7.8/respond-0.7.8-1-x86_64.pkg.tar.gz"><img src="assets/download-arch.svg" width="238" alt="Download · Arch Linux"></a> <a href="https://github.com/qeamer/Respond/releases/download/v0.7.8/respond-test_0.7.8-1_amd64.deb"><img src="assets/download-ubuntu.svg" width="238" alt="Download · Ubuntu"></a>

<a href="https://github.com/qeamer/Respond/releases/download/v0.7.8/Respond-Android-0.7.8.apk"><img src="assets/download-android.svg" width="238" alt="Download · Android"></a> <a href="IOS.md"><img src="assets/download-ios.svg" width="238" alt="Install guide · iPhone / iOS"></a>

<a href="https://snapcraft.io/respond-plus"><img src="assets/download-ubuntu-app-center.svg" width="238" alt="Get Respond+ from Ubuntu App Center"></a>

- **Windows x64** · The installer is unsigned. Windows may show an unknown-publisher warning.
- **Ubuntu App Center** · Stable Snap package. Install with `sudo snap install respond-plus`.
- **Ubuntu, Arch and Android** · Launchers open Respond in your browser.
- **iPhone** · [Add the web app to your Home Screen](IOS.md).

**Update both the app and your server.** Versions before 0.6.2 have important security holes.

[Release notes and checksums](https://github.com/qeamer/Respond/releases/tag/v0.7.8)

<a name="windows-resource-use"></a>

## ![Windows resource use](assets/section-titles/windows-resource-use.svg)

<a href="benchmarks/README.md#windows-voice-0580"><picture><source media="(max-width: 767px)" srcset="assets/mobile/call.svg"><img src="assets/windows-call.svg" alt="Mini: 0.31% CPU, 9.0 MiB RAM · Standard: 0.33% CPU, 141.0 MiB RAM · Plus: 0.32% CPU, 139.5 MiB RAM"></picture></a>

**Per client, Respond 0.5.80.** Two clients in a local voice call. [Test details](benchmarks/README.md#windows-voice-0580)

**Server footprint · [0.5.74](benchmarks/README.md#0574-idle-node).** The Linux node averaged **4.34 MiB** and **0.078% of one CPU core** while idle.

<a name="inside-respond"></a>

## <picture><source media="(max-width: 767px)" srcset="assets/mobile/inside.svg"><img src="assets/section-titles/inside-respond.svg" alt="Inside Respond"></picture>

<a href="assets/sharing.png"><img src="assets/sharing.png" width="940" alt="Respond+ 0.7.6 screen share with Elin and Mika in the viewer list at the bottom left and viewing controls at the bottom right"></a>

**Cameras** · Move and resize your preview even when alone. Group cameras stack at equal sizes. Double-click one to restore the layout.

**Screen sharing** · See who opens your stream and hear a quiet chime when someone joins. Double-click a shared screen to enter or leave full screen. The viewer list and chime require **0.7.6 on both the sharing client and the node**.

<table>
<tr><th>Standard</th><th>Plus</th></tr>
<tr>
<td valign="top"><a href="assets/standard.png"><img src="assets/standard.png" width="190" alt="Voice channels, a pinned meeting point and the Trail crew conversation"></a></td>
<td valign="top"><a href="assets/plus.png"><img src="assets/plus.png" width="650" alt="Two live polls in Plus to choose a coastal walk and a meeting time"></a><br><br><a href="assets/mini-icons.png"><img src="assets/mini-icons.png" width="98" alt="Windows Mini with microphone and expand controls"></a> &nbsp; <strong>Windows Mini</strong> · Press <kbd>F8</kbd> to switch between Standard and Mini during a call.</td>
</tr>
</table>

### ![People and rooms](assets/section-titles/people-and-rooms.svg)

<table>
<tr><th>Sign in</th><th>Manage access</th></tr>
<tr><td valign="top"><a href="assets/sign-in.png"><img src="assets/sign-in.png" width="270" alt="Sign in with a nickname and your server address"></a></td><td valign="top"><a href="assets/access-panel.png"><img src="assets/access-panel.png" width="362" alt="Owner controls for roles, one-time recovery codes, pauses and bans"></a></td></tr>
</table>

Open the shield beside **Channels** to manage roles and rooms. On an updated server, owners can generate a private recovery code for another member. Admins can help guests.

*Respond+ 0.7.6 screenshots use fictional accounts and an example screen share. Select an image to see it at full size.*

<a name="ro-plus"></a>

## ![Ro+ · Keep your voice clear](assets/section-titles/ro-keep-your-voice-clear.svg)

Ro+ is the noise filter inside Respond, made by Kent Nygjerdet with development support from Ingvar Sivle. It runs on your own device. This is what happened in 2026:

- **May–June** · First version, as an Android app that filters the microphone live at 48 kHz.
- **July** · A test bench with real recordings of typing, mouse clicks, coughing and breathing, so each change can be measured.
- **September–October** · Better timing in the filter, and tests that check quiet word starts and endings.
- **December** · Two small neural networks in the Windows app. They weaken typing, clicks, breathing and headset bumps without adding delay to the 8 ms filter. Every new version is also tested on laughter, so it is left alone.

**Next:** keys struck in the middle of a word, and more voices and headsets.

## ![Specifications](assets/section-titles/specifications.svg)

<picture><source media="(max-width: 767px)" srcset="assets/mobile/overview.svg"><img src="assets/overview.svg" alt="Respond features including native Windows Mini, the Ro+ noise filter and screen sharing."></picture>

| Feature | Respond+ 0.7.8 |
| :--- | :--- |
| Windows audio | All three modes use the native voice engine. Ro+ filters microphone audio before Opus encoding. The filter is trained mostly on one voice and headset, and keys struck in the middle of a word can still be heard. |
| Windows primary display | Windows Graphics Capture with NVIDIA NVENC (H.264, 1080p) or VP8 fallback (720p). |
| Browser screen capture | 1080p, 1440p, 4K or Source where supported. The default is 1440p with a target of 30 fps. Available sizes depend on the source. |
| Viewing | Open a share with **Show**. Double-click for full screen. The full image keeps its aspect ratio, including ultrawide sources. |
| Voice | Opus at 64 kbit/s with 10 ms packets on Windows. |
| Mobile | Microphone access and background audio depend on the browser and device. |
| [Server](HOSTING.md) | Linux x64 with SQLite. Use node 0.7.8 for viewer names, join alerts and admin-assisted recovery. |

### Sharing a 4K desktop

**Each viewer can select Auto, 1080p, 1440p or 4K.** The sender sets the maximum. Browser VP8 can supply different resolutions to different viewers. Native Windows NVENC sends one stream. For small text, zoom locally to 1.5× or 2× and pan without affecting other viewers.

**For text**, enlarge the document or browser on the sharing PC, or share just its window. Try 150% for a 1440p viewer or 200% for a 1080p viewer. **For games**, start with 1080p and check motion with the viewer before increasing quality.

Changing the stream resolution keeps the same area visible. A 24-pixel letter on a 4K desktop is about 12 pixels tall on a full-screen 1080p display, even if the stream arrives in 4K. [Compare resolutions and test results](benchmarks/README.md#reading-a-4k-desktop).

**Latency on Windows, 0.6.6**

| Step | Time |
| :--- | ---: |
| Ro+ noise filter | 8 ms |
| Voice packet | 10 ms |
| Received packet to the end of the Windows sound queue | about 27 ms, before 43 |

The last row was measured with simulated packets on one PC with a Sound BlasterX G6. The network and the sound card's own delay come in addition. The full delay from microphone to headset has not been measured for this version. [Earlier measurements](benchmarks/README.md#microphone-to-headset)

<details>
<summary>Windows controls and shortcuts</summary>

<a name="microphone"></a>

Choose your microphone and speakers separately in **Settings → Audio**. Press **Test microphone** to hear yourself as others do. In Mini, click the **R** to switch servers or disconnect.

<a name="encrypted-private-messages"></a>

Select an online nickname to send an encrypted private message.

<a name="keyboard-shortcuts"></a>

| Shortcut | Action |
| :--- | :--- |
| Hold <kbd>+</kbd> and tap <kbd>M</kbd> | Toggle mute |
| Tap <kbd>+</kbd> | Raise volume by 5 points |
| Hold <kbd>+</kbd> and tap <kbd>−</kbd> | Lower volume by 5 points |

These shortcuts pause while typing in chat. Customize them in **Settings → Keyboard shortcuts**, where you can also pick separate keys or mouse buttons for **Mic Mute** and **Speaker Mute**.

</details>

[Privacy](PRIVACY.md) · [Third-party notices](Third-party-notices.txt) · [Contact Kent Nygjerdet](mailto:qeamer@gmail.com)
