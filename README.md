<picture>
  <source media="(max-width: 767px)" srcset="assets/mobile/hero.svg">
  <source media="(prefers-color-scheme: dark)" srcset="assets/respond-hero.png">
  <img src="assets/respond-hero-light.png" alt="Respond+ voice chat for gaming and meetings, in Mini, Standard and Plus modes.">
</picture>

**Voice chat for games and meetings.** Join with an invite or host your own server. The app speaks English, Norwegian, Swedish, Danish, German, French, Spanish and Dutch.

[What's new](CHANGELOG.md) · [Host a server](HOSTING.md) · [Ro+ and latency](#ro-plus) · [Roadmap](ROADMAP.md) · [Benchmarks](benchmarks/README.md)

<a name="downloads"></a>

## ![Downloads](assets/section-titles/downloads.svg)

**Windows, Ubuntu, Arch and server 0.7.10 · Android 0.7.8**

<a href="https://github.com/qeamer/Respond/releases/download/v0.7.10/Respond-Setup-0.7.10.exe"><picture><source media="(max-width: 767px)" srcset="assets/mobile/download-windows.svg"><img src="assets/download-windows.svg" alt="Download Respond 0.7.10 for Windows x64"></picture></a> <a href="https://snapcraft.io/respond-plus"><picture><source media="(max-width: 767px)" srcset="assets/mobile/download-ubuntu-app-center.svg"><img src="assets/download-ubuntu-app-center.svg" alt="Get Respond+ from Ubuntu App Center"></picture></a> <a href="https://github.com/qeamer/Respond/releases/download/v0.7.8/Respond-Android-0.7.8.apk"><picture><source media="(max-width: 767px)" srcset="assets/mobile/download-android.svg"><img src="assets/download-android.svg" alt="Download · Android"></picture></a> <a href="IOS.md"><picture><source media="(max-width: 767px)" srcset="assets/mobile/download-ios.svg"><img src="assets/download-ios.svg" alt="Install guide · iPhone / iOS"></picture></a> <a href="https://github.com/qeamer/Respond/releases/download/v0.7.10/respond-test_0.7.10-1_amd64.deb"><picture><source media="(max-width: 767px)" srcset="assets/mobile/download-ubuntu.svg"><img src="assets/download-ubuntu.svg" alt="Download · Ubuntu"></picture></a> <a href="https://github.com/qeamer/Respond/releases/download/v0.7.10/respond-0.7.10-1-x86_64.pkg.tar.gz"><picture><source media="(max-width: 767px)" srcset="assets/mobile/download-arch.svg"><img src="assets/download-arch.svg" alt="Download · Arch Linux"></picture></a> <a href="https://github.com/qeamer/Respond/releases/download/v0.7.10/respond-node-0.7.10-linux-amd64"><picture><source media="(max-width: 767px)" srcset="assets/mobile/download-node.svg"><img src="assets/download-node.svg" alt="Download Respond 0.7.10 Linux server-node for x64"></picture></a>

**Update both the app and your server.** Versions before 0.6.2 have important security holes.

<details>
<summary>Before you install</summary>

- **Windows x64** · The installer is unsigned. Windows may show an unknown-publisher warning.
- **Ubuntu App Center** · Stable Snap package. Install with `sudo snap install respond-plus`.
- **Ubuntu, Arch and Android** · Launchers open Respond in your browser.
- **iPhone** · [Add the web app to your Home Screen](IOS.md).

[Release notes and checksums](https://github.com/qeamer/Respond/releases/tag/v0.7.10)

</details>

<a name="windows-resource-use"></a>

## ![Windows resource use](assets/section-titles/windows-resource-use.svg)

<a href="benchmarks/README.md#windows-voice-0710"><picture><source media="(max-width: 767px)" srcset="assets/mobile/call.svg"><img src="assets/windows-call.svg" alt="Mini: 0.23% CPU, 11.5 MiB RAM · Standard: 0.82% CPU, 214.8 MiB RAM · Plus: 1.27% CPU, 213.6 MiB RAM"></picture></a>

Respond+ 0.7.10 in a real voice call, without video. CPU is a share of the whole PC. [Test details](benchmarks/README.md#windows-voice-0710) · [Server](benchmarks/README.md#0574-idle-node)

<a name="inside-respond"></a>

## ![Inside Respond](assets/section-titles/inside-respond.svg)

<table>
<tr><th>Group cameras</th><th>Screen sharing</th></tr>
<tr>
<td width="46%" valign="top"><a href="assets/cameras.png"><img src="assets/cameras.png" alt="Respond+ 0.7.8 with two equal camera tiles and the channel chat"></a><br><br>Drag and resize your preview.</td>
<td width="54%" valign="top"><a href="assets/sharing.png"><img src="assets/sharing.png" alt="Respond+ 0.7.8 showing a shared screen and viewer names"></a><br><br>Double-click for full screen. See who is watching.</td>
</tr>
</table>

<table>
<tr><th>Standard</th><th>Plus</th></tr>
<tr>
<td valign="top"><a href="assets/standard.png"><img src="assets/standard.png" width="190" alt="Voice channels, a pinned meeting point and the Trail crew conversation"></a></td>
<td valign="top"><a href="assets/plus.png"><img src="assets/plus.png" width="650" alt="Two live polls in Plus to choose a coastal walk and a meeting time"></a><br><br><a href="assets/mini-icons.png"><img src="assets/mini-icons.png" width="98" alt="Windows Mini with microphone and expand controls"></a> &nbsp; <strong>Windows Mini</strong> · Press <kbd>F8</kbd> to switch between Standard and Mini during a call.</td>
</tr>
</table>

<details>
<summary>More screenshots: sign in, access and Ro+</summary>

<table>
<tr><th>Sign in</th><th>Manage access</th><th>Ro+ in settings</th></tr>
<tr><td valign="top"><a href="assets/sign-in.png"><img src="assets/sign-in.png" width="270" alt="Sign in with a nickname and your server address"></a></td><td valign="top"><a href="assets/access-panel.png"><img src="assets/access-panel.png" width="362" alt="Owner controls for roles, one-time recovery codes, pauses and bans"></a></td><td valign="top"><a href="assets/roplus.png"><img width="225" src="assets/roplus.png" alt="Respond+ audio settings with the Ro+ noise filter enabled"></a></td></tr>
</table>

Open the shield beside **Channels** to manage roles and rooms. On an updated server, owners can generate a private recovery code for another member. Admins can help guests.

*Respond+ 0.7.8 screenshots use fictional accounts, anonymous silhouettes and an example screen share. Select an image to see it at full size.*

</details>

<a name="ro-plus"></a>

## ![Ro+ · Keep your voice clear](assets/section-titles/ro-keep-your-voice-clear.svg)

Ro+ reduces keyboard taps, mouse clicks and breath noise on your device before Respond sends your voice. It is always on. A key pressed while you speak can still be audible.

The filter adds **8 ms**, measured in 0.7.8. Your sound devices, the network and the playback queue add more.

[Compare filter measurements and physical tests](benchmarks/README.md#voice-timing)

<details>
<summary>How Ro+ was developed</summary>

Kent Nygjerdet developed Ro+ with support from Ingvar Sivle.

- **May–June** · First version, as an Android app that filters the microphone live at 48 kHz.
- **July** · A test bench with real recordings of typing, mouse clicks, coughing and breathing, so each change can be measured.
- **September–October** · Better timing in the filter, and tests that check quiet word starts and endings.
- **December** · The native Windows filter uses two small neural networks. The test set includes quiet speech, clicks and laughter.

</details>

## ![Specifications](assets/section-titles/specifications.svg)

<picture><source media="(max-width: 767px)" srcset="assets/mobile/overview.svg"><img src="assets/overview.svg" alt="Respond features including native Windows Mini, the Ro+ noise filter and screen sharing."></picture>

<details>
<summary>Full specifications</summary>

| Feature | Respond+ 0.7.10 |
| :--- | :--- |
| Windows audio | All three modes use the native voice engine. Ro+ filters microphone audio before Opus encoding. The filter is trained mostly on one voice and headset, and keys struck in the middle of a word can still be heard. |
| Windows primary display | Windows Graphics Capture with H.264 from NVIDIA NVENC, AMD AMF or Intel QSV, 1440p by default, or VP8 fallback (720p). This path targets up to 30 fps. Encoding on AMD and Intel hardware has not been tested yet. |
| Browser screen capture | 1080p, 1440p, 4K or Source where supported. The default is 1440p with a target of 30 fps. Available sizes depend on the source. |
| Viewing | Open a share with **Show**. Double-click for full screen. The full image keeps its aspect ratio, including ultrawide sources. |
| Windows voice | 48 kHz mono, Opus at a target of 64 kbit/s, 480 samples per 10 ms packet. The microphone skips effects added by Windows when possible. Ro+ is always on. |
| Ubuntu and Arch | Launch Respond in your browser. Voice uses WebRTC and Opus. Device support and timing depend on the browser. |
| Cameras | Move or resize a solo preview, stack cameras at equal sizes, and keep them compact during a share. |
| Mobile | Microphone access and background audio depend on the browser and device. |
| [Server](HOSTING.md) | Linux x64 with SQLite. Use node 0.7.6 or later for viewer names, join alerts and admin-assisted recovery. |

</details>

<a name="sharing-a-4k-desktop"></a>

<details>
<summary>Sharing a 4K desktop</summary>

**Each viewer can select Auto, 1080p, 1440p or 4K.** The sender sets the maximum. Browser VP8 can supply different resolutions to different viewers. Native Windows NVENC sends one stream. For small text, zoom locally to 1.5× or 2× and pan without affecting other viewers.

**For text**, enlarge the document or browser on the sharing PC, or share just its window. Try 150% for a 1440p viewer or 200% for a 1080p viewer. **For games**, start with 1080p and check motion with the viewer before increasing quality.

Changing the stream resolution keeps the same area visible. A 24-pixel letter on a 4K desktop is about 12 pixels tall on a full-screen 1080p display, even if the stream arrives in 4K. [Compare resolutions and test results](benchmarks/README.md#reading-a-4k-desktop).

</details>

<a name="what-affects-voice-latency"></a>

<details>
<summary>What affects voice latency?</summary>

The microphone delivers audio in blocks. Ro+ processes those samples locally, then the encoder sends each completed packet. The server forwards the encoded audio. The listener keeps a short queue to cover uneven arrivals. Reducing that queue too far can cut into words when packets arrive late.

Windows can also add its own effects to a microphone. Respond 0.7.9 skips them when possible. On one Antlion USB microphone this saved **30 ms**. [See the test](benchmarks/README.md#low-microphone-latency).

[See the 0.7.8 filter results and the separate Windows test build](benchmarks/README.md#voice-timing) · [Older microphone-to-headset measurements](benchmarks/README.md#microphone-to-headset)

</details>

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
