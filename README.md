<picture>
  <source media="(max-width: 767px)" srcset="assets/mobile/hero.svg">
  <source media="(prefers-color-scheme: dark)" srcset="assets/respond-hero.png">
  <img src="assets/respond-hero-light.png" alt="Respond+ voice chat for gaming and meetings, in Mini, Standard and Plus modes.">
</picture>

**Voice chat for games and meetings.** Join with an invite or host your own server. The app speaks English, Norwegian, Swedish, Danish, German, French, Spanish and Dutch.

[What's new](CHANGELOG.md) · [Host a server](HOSTING.md) · [Roadmap](ROADMAP.md) · [Benchmarks](benchmarks/README.md)

<a name="downloads"></a>

## ![Downloads](assets/section-titles/downloads.svg)

**Windows, Ubuntu, Arch, Android and server 0.6.8**

<a href="https://github.com/qeamer/Respond/releases/download/v0.6.8/Respond-Setup-0.6.8.exe"><img src="assets/download-windows.svg" width="238" alt="Download Respond 0.6.8 for Windows x64"></a> <a href="https://github.com/qeamer/Respond/releases/download/v0.6.8/respond-node-0.6.8-linux-amd64"><img src="assets/download-node.svg" width="238" alt="Download Respond 0.6.8 Linux server-node for x64"></a>

<a href="https://github.com/qeamer/Respond/releases/download/v0.6.8/respond-0.6.8-1-x86_64.pkg.tar.gz"><img src="assets/download-arch.svg" width="238" alt="Download · Arch Linux"></a> <a href="https://github.com/qeamer/Respond/releases/download/v0.6.8/respond-test_0.6.8-1_amd64.deb"><img src="assets/download-ubuntu.svg" width="238" alt="Download · Ubuntu"></a>

<a href="https://github.com/qeamer/Respond/releases/download/v0.6.8/Respond-Android-0.6.8.apk"><img src="assets/download-android.svg" width="238" alt="Download · Android"></a> <a href="IOS.md"><img src="assets/download-ios.svg" width="238" alt="Install guide · iPhone / iOS"></a>

<a href="https://snapcraft.io/respond-plus"><img src="assets/download-ubuntu-app-center.svg" width="238" alt="Get Respond+ from Ubuntu App Center"></a>

- **Windows x64** · The 44.51 MB installer is unsigned. Windows may show an unknown-publisher warning.
- **Ubuntu App Center** · Stable Snap package. Install with `sudo snap install respond-plus`.
- **Ubuntu, Arch and Android** · Launchers open Respond in your browser.
- **iPhone** · [Add the web app to your Home Screen](IOS.md).

**Update both the app and your server.** Versions before 0.6.2 have important security holes.

[Release notes and checksums](https://github.com/qeamer/Respond/releases/tag/v0.6.8)

<a name="windows-resource-use"></a>

## ![Windows resource use](assets/section-titles/windows-resource-use.svg)

<a href="benchmarks/README.md#windows-voice-0580"><picture><source media="(max-width: 767px)" srcset="assets/mobile/call.svg"><img src="assets/windows-call.svg" alt="Mini: 0.31% CPU, 9.0 MiB RAM · Standard: 0.33% CPU, 141.0 MiB RAM · Plus: 0.32% CPU, 139.5 MiB RAM"></picture></a>

**Per client, Respond 0.5.80.** Two clients in a local voice call. [Test details](benchmarks/README.md#windows-voice-0580)

**Server footprint.** The Linux node averaged **4.34 MiB** and **0.078% of one CPU core** while idle.

<a name="inside-respond"></a>

## <picture><source media="(max-width: 767px)" srcset="assets/mobile/inside.svg"><img src="assets/section-titles/inside-respond.svg" alt="Inside Respond"></picture>

<table>
  <tr><th>Mini</th><th>Standard</th><th>Plus</th></tr>
  <tr>
    <td valign="top"><a href="assets/mini-icons.png"><picture><source media="(max-width: 767px)" srcset="assets/mobile/open.svg"><img src="assets/mini-icons.png" width="196" alt="Native Windows Mini with a red lower edge and a filled microphone shown ready, muted and speaking"></picture></a></td>
    <td valign="top"><a href="assets/standard.png"><picture><source media="(max-width: 767px)" srcset="assets/mobile/open.svg"><img src="assets/standard.png" width="180" alt="Standard demo with fictional members ida, orion, helga, buster and nova in Room.1, and skuld, yama and hera in Room.2. Small icons show who is muted."></picture></a></td>
    <td valign="top"><a href="assets/plus.png"><picture><source media="(max-width: 767px)" srcset="assets/mobile/open.svg"><img src="assets/plus.png" width="410" alt="Plus demo with fictional users, channel chat and editable polls"></picture></a></td>
  </tr>
</table>

### ![People and rooms](assets/section-titles/people-and-rooms.svg)

<a href="assets/access-panel.png"><img src="assets/access-panel.png" width="340" alt="Access panel with fictional accounts, listing one owner, one admin, two moderators and guests, with a Guest, Mod or Admin choice on each row"></a>

The shield beside **Channels** opens one list of everyone with an account. Pick who is a guest, moderator or admin, undo a mistake, or make someone a moderator for 12 hours. Rooms get their names and passwords in the same place.

Screenshots use fictional demo accounts. On Windows, use **F9** and **F10** to switch modes without leaving the call.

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

| Platform | Technical details |
| :--- | :--- |
| Windows audio | All three modes use the native voice engine. Ro+ filters microphone audio before Opus encoding. The filter is trained mostly on one voice and headset, and keys struck in the middle of a word can still be heard. |
| Mobile | Microphone access and background audio depend on the browser and device. |
| [Server](HOSTING.md) | Linux x64 with SQLite. Windows video requires node 0.5.79 or later. |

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
