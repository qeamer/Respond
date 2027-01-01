# Changelog

[Download Respond](README.md#downloads) · [Benchmarks](benchmarks/README.md) · [Host a server](HOSTING.md)

## Highlights · November 2026 to January 2027

| When | Major change | What it means for you |
| --- | --- | --- |
| **1 Jan · 0.7.15** | **A new mark and larger pictures** | Shared screens and cameras open larger, and Mini shows who is speaking. |
| **31 Dec · 0.7.14** | **A new look and an Info channel** | A calmer window, easier chat and settings, figures for rooms and one place for messages to the whole server. |
| **30 Dec · 0.7.13** | **Switch what you share** | Change the screen or program without stopping the share. Chat pictures open large over Respond. |
| **29 Dec · 0.7.12** | **Stereo sound when you share** | Hear games, music and video in stereo with higher quality. Push-to-talk can also work in programs that run as administrator. |
| **29 Dec · 0.7.11** | **A tidier chat** | See which day a message is from, get more room for text and read all pinned messages at a glance. |
| **27 Dec · 0.7.10** | **One window for sharing** | Pick a screen or program from pictures on Windows. Sound is on from the start. |
| **27 Dec · 0.7.9** | **Sharper sharing and a faster microphone** | Share at 1440p with a live preview, cut microphone delay on some devices and download chat images. |
| **27 Dec · 0.7.8** | **Camera layout** | Resize your solo preview or stack group cameras at equal sizes. |
| **26 Dec · 0.7.7** | **Adaptive viewing** | Choose viewing quality independently, zoom in on text and find server settings with `/config`. |
| **26 Dec · 0.7.6** | **Screen sharing and account recovery** | See who watches, hear when someone joins and recover a member’s nickname without resetting the server. [Upgrade the node](HOSTING.md#admin-commands). |
| **21–25 Dec** | **Watch on demand** | Choose which shares to open. Move cameras independently and keep your call through brief network interruptions. |
| **14–20 Dec** | **Native Windows voice** | Keep talking in Mini while the main window is closed. Switch devices during a call. [See measured CPU and RAM](benchmarks/README.md#windows-voice-0580). |
| **7–13 Dec** | **Live quality switching** | Change resolution mid-share. [See what reached the receiver](benchmarks/README.md#switching-resolution-during-a-share). |
| **5–6 Dec** | **Public 0.5 launch** | Choose Mini, Standard or Plus for voice, chat and group planning. |
| **November · development** | **Ro+ voice work** | Prepared Windows filter packaging and investigated why the start of a word could sound too quiet. |

<!-- Keep Monday–Sunday releases together. Group small fixes under the relevant week. -->

<h2><img src="assets/section-titles/week-28-december-3-january.svg" alt="28 December 2026 – 3 January 2027 · 0.7.11–0.7.15"></h2>

### 0.7.15 · A new mark and larger pictures

- **Info stays separate from voice.** Hover over Info to preview the three latest notices without marking them as read. Click to read the full board. Press Esc to dismiss the preview. Update the server as well to prevent older clients from joining Info as a room.
- **Clearer figures and Windows icons.** The figure picker now uses 29 compact drawings. The Start menu and taskbar use a simpler mark with 18 sizes.
- **Ro+ on Windows.** Coughs and throat clearing can be reduced by up to 54 dB. Ro+ uses the existing 8 ms of audio buffering. Some coughs can still come through, and some laughs may sound quieter.
- **Group video.** Your own camera preview stays clear of the other cameras while you share a screen.
- **Already using an earlier 0.7.15 build?** Run the latest Windows installer again to get these changes. The automatic updater skips builds with the same version number.
- <img src="assets/tags/big-improvement.svg" alt="Big improvement:" height="18"> **Larger screens and cameras.** When you press **Show**, a shared screen opens about twice as wide in Standard, and cameras start larger too. Plus opens narrower, and widens while someone shows a picture. A window you have made larger yourself keeps its size.
- **A new mark.** Respond has a red devil with a voice line for a mouth, and a brushed steel look. You see it in the window, in Mini, on the taskbar and in the installer.
- **Mini shows who is speaking.** The bar has the name of the channel and the person who speaks, small bars that follow your own voice, and a headphones button to turn off sound.
- **Edit saved servers.** Right-click a server in your favourites to change or remove it.
- **Echo cancellation for laptops.** A new choice in the audio settings for a built-in microphone and speakers. It is off until you turn it on, and works only when Windows and your sound driver support it.
- **Small fixes.** No connect sound when you go from Mini to Standard, room figures also show in pinned messages, and Info is easier to read.
- **Testing** · We tested installation and sign-in on Windows, two-way audio on a local connection and the camera layout with four participants. Laptop echo cancellation still needs a real call.
- **Server compatibility** · The Windows app can still connect to older servers. Update the server to enable the Info join restriction and deliver the new interface to browsers and phones.

### 0.7.14 · A new look and an Info channel

- <img src="assets/tags/big-improvement.svg" alt="Big improvement:" height="18"> **A calmer look.** The sign-in page has a dark background with red waves. The bottom bar has clear buttons and a new mark, and Mini is a rounded plate with a microphone button that turns red while you speak.
- <img src="assets/tags/important.svg" alt="Important:" height="18"> **Info channel.** One place for rules, links, pictures and messages to the whole server. It opens in its own window while you stay in your voice room. Administrators and moderators write there, and an administrator can open it for everyone. A red dot shows what is new. **The server must be updated to 0.7.14.** Everyone on the server can read all of it, also people who join later.
- **Figures for rooms.** Pick one of 29 red devils, or an emoji, when you name a room. Older versions show a short code such as `:pizza:` instead of the figure.
- **Easier chat to read.** In channel chat the name has its own line with the time beside it. Private messages are bubbles, with your own to the right. The newest message stays in view while pictures load.
- **Clearer settings.** Sound uses wide sound bars, and the microphone level has a green bar of its own. The volume you set for one person now stops at 150%, not 200%.
- **A new installer.** The same dark look on every page, one click less, and an **Update** button when Respond is already installed.
- **Testing** · Update from 0.7.13 was run on a clean Windows machine. The new look has not been tried in a longer call yet.
- **Server compatibility** · The Windows app works with older servers, but Info needs 0.7.14. Browsers and phones get the new look when the server is updated.

### 0.7.13 · Switch what you share, and larger chat pictures

- <img src="assets/tags/big-improvement.svg" alt="Big improvement:" height="18"> **Switch source while you share.** A button beside your preview changes the screen or program on Windows without stopping the share. Viewers keep the old picture until the new one is ready.
- **Large pictures from the chat.** On Windows a picture opens in its own window over Respond, and Respond keeps its size. Drag to move it. Click it or press Esc to close. Browsers still show it on the page.
- **Files open as administrator too.** The file window did not open from the paperclip or **Files** when Respond ran as administrator. Now it does.
- **Upload sound.** A short sound tells you when your file is uploaded.
- **One update for everyone.** Some of these changes were added to the 0.7.12 files after release, so not everyone with 0.7.12 has them. The Windows app now offers 0.7.13 as a normal update.
- **Server compatibility** · The Windows app needs no server update. The protocol and database are unchanged.

### 0.7.12 · Better sound when you share, and push-to-talk in more programs

- <img src="assets/tags/big-improvement.svg" alt="Big improvement:" height="18"> **Share sound in stereo.** Games, music and video are sent at 160 kbit/s in stereo instead of about 65 kbit/s in mono. Everyone who listens needs 0.7.12 to hear stereo. Older versions still hear mono.
- <img src="assets/tags/important.svg" alt="Important:" height="18"> **Push-to-talk in administrator programs.** Windows hides your talk key while a program that runs as administrator is in front, and Respond now tells you so. You can also turn on **Make push-to-talk work in more programs** in the audio settings. Windows may then ask for permission when you sign in. Respond itself does not run as administrator, and mute and other shortcuts are not covered.
- **Sharing starts more reliably.** A busy PC gets more time before Respond falls back to 720p. The VP8 choice is gone, and stays as the automatic fallback.
- **Cleaner quality changes.** Changing resolution during a share no longer risks a broken picture.
- **Files open as administrator too.** The file window did not open from the paperclip or **Files** when Respond ran as administrator. Now it does.
- **Upload sound.** A short sound tells you when your file is uploaded.
- **Switch source while you share.** A new button beside your preview changes the screen or program without stopping the share.
- **Pictures in chat.** Opening a picture no longer enlarges the whole Respond window.
- **Added after release.** The last four changes came in replaced files, so not everyone with 0.7.12 has them. [Update to 0.7.13](https://github.com/qeamer/Respond/releases/tag/v0.7.13) to get them all.
- **Server compatibility** · The Windows app needs no server update. Browsers and phones get stereo when the server is updated to 0.7.12. The protocol and database are unchanged.

### 0.7.11 · A tidier chat and calmer window

- <img src="assets/tags/big-improvement.svg" alt="Big improvement:" height="18"> **Days in the chat.** Lines mark today, yesterday and earlier days, in channels and private messages.
- **More room for text.** Messages from the same person are grouped and use the full width. Point at a message to see its time. Phones always show it.
- **Find yourself quickly.** Your own name is red in the chat. Everyone else is white.
- **Pinned messages** are listed above the chat, up to three at once. Before, only the newest was visible.
- **Right-click menu** with clearer text. Access, pause and ban are set apart. Change someone’s volume there, or click their row.
- **Moving people** as an admin no longer says a request was sent, since they move at once.
- **Audio settings** are grouped in cards, and push-to-talk keys look like keyboard keys.
- **Less work for the PC.** The connection light glows steadily instead of pulsing, so an idle window no longer redraws all the time. It brightens when you point at it.
- **Server compatibility** · The Windows app needs no server update. Browsers and phones get the new look when the server is updated to 0.7.11. The protocol and database are unchanged.

<h2><img src="assets/section-titles/week-21-27-december.svg" alt="21–27 December 2026 · 0.5.97–0.7.10"></h2>

<img src="assets/tags/important.svg" alt="Important:" height="18"> **Update both the app and the server.** Versions before 0.6.2 let a hostile server run code in the app.

### 0.7.10 · One window for sharing on Windows

- <img src="assets/tags/big-improvement.svg" alt="Big improvement:" height="18"> **Choose what to share** in one window. Whole screens and programs sit side by side with pictures, and your primary screen is already chosen. Double-click a picture to share it at once.
- **Sound is on from the start.** A program shares its own sound, including its other windows and tabs. A whole screen shares everything the PC plays except Respond. Turn it off with **Share sound** before you start.
- **Programs use the graphics card** like whole screens, up to 4K. The share stops when you close the program.
- **Surround setups** share sound at the right level. Windows made stereo sound far too quiet on a 7.1 output.
- **Testing** · Capture and sound were tested on one Windows PC with NVIDIA graphics. Sound has not been tested in a call yet.
- **Correction to 0.7.9** · Those notes said a shared window included sound by default. That change did not reach the window most people use. It works from 0.7.10.
- **Server compatibility** · No server changes. A 0.7.9 node does not need this update.

### 0.7.9 · Screen sharing and microphone latency

- <img src="assets/tags/big-improvement.svg" alt="Big improvement:" height="18"> **Screen sharing on Windows** starts at 1440p, and you can change the resolution while sharing. A live preview shows your own share. Hide it without stopping the stream.
- **Graphics card encoding** can use NVIDIA NVENC, AMD AMF or Intel QSV, with 720p VP8 as a fallback. The bitrate adapts to the number of viewers. Encoding has been tested on an NVIDIA card. Tests on physical AMD and Intel hardware remain.
- <img src="assets/tags/big-improvement.svg" alt="Big improvement:" height="18"> **Lower microphone latency on Windows** is automatic. Respond skips the effects Windows adds to a microphone. One Antlion USB microphone delivered speech **30 ms earlier**. Microphones without such effects may gain little. If a microphone refuses this mode, Respond uses the normal one. Use a headset, since echo through speakers is untested.
- **Ro+ is always on.** The switch is gone, and settings describe what the filter does.
- **Voice** packets leave at a steadier pace after the microphone opens, and the last fade at the end of speech is kept.
- **Large video calls** use a gallery. Cameras use less bandwidth during screen sharing with 8–14 visible cameras.
- **Memory** · Video buffers are reused. A local test node used 276 MiB instead of 311 MiB with 10 cameras and 10 shares. This saving needs the 0.7.9 node.
- **Sharing a window** · Correction: sound was not on by default in 0.7.9. This is fixed in 0.7.10.
- **Microphone test** shows a live level again. Green is loud enough for others to hear, red is below the threshold.
- **Chat images** can be downloaded from the thumbnail or the large view.
- **Server compatibility** · No database or protocol changes since 0.7.7. The Windows app can be updated on its own. Viewer names and join alerts still need node 0.7.6 or later. Upgrade the node to 0.7.9 for the updated web interface, which the Ubuntu, Arch, Android and iPhone clients use.

### 0.7.8 · Camera layout

[View the 0.7.8 gallery](README.md#inside-respond) · [Ro+ specifications and voice timing](benchmarks/README.md#voice-timing)

- **Solo preview** starts centred. Drag it to move it or use the red corners to resize.
- **Group cameras** stack at equal sizes with your own preview last. Double-click a camera to restore the automatic layout after manual adjustments.
- **Screen sharing** keeps camera overlays compact. The stacked layout returns when sharing ends.
- **Server compatibility** · The native Windows camera layout works with 0.7.6 and 0.7.7 nodes. Upgrade the node to 0.7.8 for the web interface, including browser-based mobile clients. No database or protocol changes since 0.7.7. Moving admins as a moderator still requires a 0.7.7 or later node.

### 0.7.7 · Screen sharing, moderation and sound

- <img src="assets/tags/big-improvement.svg" alt="Big improvement:" height="18"> **Viewers** can choose Auto, 1080p, 1440p or 4K within the available source quality. Zoom to 1.5× or 2× and pan to read small text. Opening **Show** starts receiving the share and its audio.
- **Senders** can serve different resolutions over browser VP8 when needed. Windows Graphics Capture with NVENC still sends one stream. Upgrade both clients and the node for adaptive delivery.
- **Linux hosts** get a missing `server.conf` beside the database even on manual startup. Existing files are preserved. Use `/config` to locate it and `/help` for commands.
- **Moderators** can move admins between rooms. Owner protection and role permissions remain in place.
- **Windows** previews playback volume immediately. Cancel restores the previous level.
- **Android** remembers only the server origin, dropping invitation paths and parameters from saved addresses.

### 0.7.6 · Screen sharing and server tools

- Double-click a remote screen share to enter or leave full screen. Controls stay at the bottom right. Camera corners are easier to see.
- When you share, a small label shows who opened the stream. A quiet sound announces new viewers. Update the node and client for this feature.
- Improved server favorites, sign-in feedback, image previews and pinned messages.
- Windows primary display sharing offers NVENC with a VP8 fallback.
- Server owners can issue a private, time-limited recovery code for one member.
- Linux admins can use `./start guide` or read [commandolines.txt](https://github.com/qeamer/Respond/releases/download/v0.7.6/commandolines.txt). The server console supports `/check` and `/update`.

### Desktop and Mini

- **Channel tiles** — Rooms are tiles with the names of everyone inside. Your own room has a red edge.
- **Sign-in** — The blue background is back on a tidier page. Choosing a saved server fills in the fields.
- **Icons and text** — Filled icons, the Titillium Web font and clearer red text. Red marks only what is off, active or added.
- **Invite** — The button is calm, and messages show below the buttons.
- **Settings** — Clearer navigation and sliders. Everything fits the standard window.
- **Mini** — Its own icon in Task Manager, smooth corners and a right-click menu. It opens at once in the middle of the screen, no longer ends up behind the game after a switch, and uses the pinned Respond button on the taskbar.

### Video and reconnects

- **Screen share volume** — A speaker button on shares you watch, also in full screen and in the separate window, where the old one was greyed out.
- **Black screen shares** — Camera and screen shares in the Windows app no longer go black now and then while someone talks.
- **Watch a share when you want** — A screen share waits until you press **Show** beside the name. Before that nothing is sent to you. Turn it off again with the small screen icon, or by right-clicking it. Its sound stops too.
- **Shares stay** — Changing channel in the Windows app no longer loses the pictures in the new channel.
- <img src="assets/tags/big-improvement.svg" alt="Big improvement:" height="18"> **Smoother games** — Shared games favour steady motion: about 30 pictures a second in a two-browser test with fast 1080p motion, up from 11–14. Each viewer receives up to 6 Mbit/s. A PC already at full load can still share unevenly.
- **Move every camera** — Cameras can be moved over both screens when several people share, and they line up with each other. They shrink together in a smaller window, so they stay apart. Names on cameras are small and see-through.
- <img src="assets/tags/big-improvement.svg" alt="Big improvement:" height="18"> **Repairs itself** — A voice or picture that stops for one person is renewed without changing channel. After a network drop, the Windows app also stops rebuilding its pictures at every later change of channel.
- **Someone leaves** — A short, low sound tells when someone leaves your channel or loses the connection. It does not play in Mini.

### Voice

- <img src="assets/tags/big-improvement.svg" alt="Big improvement:" height="18"> **Noise filter on Windows** — Much weaker typing, clicks, breathing, sniffing and headset bumps, without dampening laughter or adding delay. Trained mostly on one voice and headset; keys struck inside words can still be heard.
- **Less delay on Windows** — Voices wait about 16 ms less before they are played, measured on one PC with a Sound BlasterX G6. Other sound cards may gain less.
- **Start on Windows** — Respond no longer closes by itself or shows an empty window now and then when it opens.
- **No microphone or speakers** — The Windows app connects anyway, and voice starts when you plug them in.
- **Test microphone** — One button lets you hear yourself as others do. New Windows installs start at 25% sensitivity; your own value is kept.
- **Sound quality** — Everyone gets 64 kbit/s with the lowest delay. The choice is gone.
- **Shortcuts** — Separate keys, combinations or mouse buttons 3–5 for microphone and speaker mute. F8 switches between Mini and Standard. They work inside games on Windows.

### Rooms and server

- **People and rooms** — The shield opens one list for picking admins and moderators, with undo, moderator for 12 hours and a 10 minute pause. Create, rename and lock rooms there too.
- **Room names** — Room 5 is back, and the default names have no full stop. Rooms you renamed keep their names.
- **Large groups** — The Windows app keeps the call in rooms with more than 25 people, and the server sends far less traffic. Tested with 64 simulated clients, not yet with that many people.
- **Network drops** — Voice comes back by itself, and you stay signed in past 12 hours while connected.

### Security, privacy and memory

- <img src="assets/tags/important.svg" alt="Important:" height="18"> **Security** — The server limits floods, password guesses and silent connections, and logs role changes, pauses and bans.
- **Privacy** — No central diagnostic requests. External image previews need a click; uploaded and node-hosted images still load automatically. A notice shows when a room is recorded.
- **Memory** — A minimized Windows window hands memory back: 237 to 138 MB for the whole app in one test. The first load is 207 KB instead of 639.

<h2><img src="assets/section-titles/week-14-20-december.svg" alt="14–20 December 2026 · 0.5.57–0.5.96"></h2>

- <img src="assets/tags/big-improvement.svg" alt="Big improvement:" height="18"> **Voice and Mini** — Mini remembers an early Expand click while Standard is closing. The Windows receiver adapts to repeated network delays and shortens the buffer again when arrivals stabilize. Native voice in Mini, reconnect after brief network loss, faster channel switching, and PTT or voice activation while a game is focused. Windows Mini lights up while PTT is held, moves by dragging its controls, and reuses the active session on repeated launch. Two installed Windows clients verified that speech reached the receiver after switching between Sound BlasterX G6 and Realtek with Respond in the background, using both PTT and voice activation. The selected mode persisted after restart. Individual voice volume saves automatically and every participant can be muted locally with a right-click.
- **Camera and screen sharing** — In-app source pickers, window previews, game audio, per-viewer controls, and recovery when video is interrupted. Windows sharing offers 1080p, 1440p and 4K at up to 30 FPS.
- **Chat and Plus** — Drag the handle above chat to resize it in Standard and Plus. Image previews, hover enlargement, safer file uploads, clearer pins, and editable tasks, polls and decisions.
- **Interface** — Compact channel lists, updated icons and colors, quieter notices, a glass-finish Windows Mini with a red lower edge and a filled microphone that shows speech or mute, and clearer microphone/headset mute markers.
- **Reliability and updates** — Windows defaults to AppData. The installer checks folder access and supports Program Files with administrator approval. Updates reuse the selected folder. Also includes update progress, device recovery improvements and security dependency updates.
- **Android** — Signed 0.5.96 launcher, with the same signing identity as the previously emulator-tested 0.5.86.
- **Ubuntu App Center** — Respond+ is available as a signed [Snap package](https://snapcraft.io/respond-plus) on the stable channel.

<h2><img src="assets/section-titles/week-7-13-december.svg" alt="7–13 December 2026 · 0.5.37–0.5.56"></h2>

- **Audio** — Ro+ noise suppression controls, gentler filtering around speech, remembered audio devices, and bitrate adaptation during packet loss.
- **Sharing** — Camera and screen controls for resolution, positioning and volume, with improved recovery and fullscreen behavior.
- **Accounts and interface** — Recovery codes, clearer device settings, AFK handling, Linux launchers, and updated translations.
- <img src="assets/tags/important.svg" alt="Important:" height="18"> **Security** — Updated WebRTC and desktop framework dependencies. Update both the Windows app and server node.

## Earlier 0.5 releases

- **0.5.21–0.5.36** — Camera and screen sharing together, separate share volume, remembered headsets, chat improvements, and reconnect handling.
- **0.5.10–0.5.20** — Resizable Standard and Plus, separate microphone and headphone mute, webcam selection, and server administration controls.
- **0.5.0–0.5.9** — Initial Mini, Standard and Plus modes with voice, channels, chat, polls, Ro+ microphone filtering and Windows/Linux downloads.

[All available releases](https://github.com/qeamer/Respond/releases)
