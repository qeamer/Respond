# Changelog

[Download Respond](README.md#downloads) · [Benchmarks](benchmarks/README.md) · [Host a server](HOSTING.md)

**Changelog rule** — Keep all releases from Monday to Sunday in one weekly block. Put small fixes in short bullets under that week. Do not add a separate section for each patch version.

<h2><img src="assets/section-titles/week-21-27-december.svg" alt="21–27 December 2026 · 0.5.97–0.6.8"></h2>

- **Channel tiles (0.6.8)** — Rooms are now tiles with the names of the people inside. Your own room stands out with a red edge, and rooms with people are brighter than empty ones.
- **Without a microphone or speakers (0.6.8)** — The Windows app connects anyway, and voice starts when you plug them in.
- **Sign-in (0.6.8)** — A tidier page. Choosing a saved server fills in the fields.
- **Rooms (0.6.8)** — Room 5 is back, and the full stop in the default room names is gone. Rooms you renamed keep their names.
- **Text (0.6.8)** — The app uses the Titillium Web font, and red text is easier to read.
- **Security (0.6.2)** — Update both the app and the server. Earlier versions let a hostile server run code in the app. The server also limits floods, password guesses and silent connections, and logs role changes, pauses and bans.
- **Large groups and network drops (0.6.7)** — Update both the app and the server. Voice comes back by itself after a network drop, and the Windows app keeps the call in rooms with more than 25 people. The server sends far less traffic in rooms of ten or more. Tested with 64 simulated clients, not yet with that many people.
- **Staying signed in (0.6.7)** — A session no longer ends after 12 hours while you are connected.
- **Memory on Windows (0.6.7)** — A minimized window hands memory back: 237 to 138 MB for the whole app in one test.
- **Sound quality (0.6.7)** — The choice is gone. Everyone gets 64 kbit/s with the lowest delay; Studio added 10 ms.
- **Mini (0.6.7)** — Its own icon in Task Manager, smooth corners and a right-click menu.
- **People and rooms** — A new access panel behind the shield. Pick admins and moderators from one list, with undo, moderator for 12 hours and a 10 minute pause. Create, rename and lock rooms there too.
- **Sound on Windows** — Much weaker typing, clicks, breathing, sniffing and headset bumps, without dampening laughter or adding delay. Trained mostly on one voice and headset; keys struck inside words can still be heard.
- **Less delay on Windows (0.6.6)** — Voices wait about 16 ms less before they are played, measured on one PC with a Sound BlasterX G6. Other sound cards may gain less.
- **Test microphone** — One button lets you hear yourself as others do, on Windows and in browsers. From 0.6.6 it always uses voice activation, so you also hear what is held back, and you can adjust the sensitivity meanwhile.
- **Voice activation (0.6.6)** — New Windows installs start at 25% sensitivity. Your own saved value is kept.
- **Icons (0.6.3–0.6.4)** — New filled icons that are easier to see, also in Mini. Red marks only what is off, active or added.
- **Interface** — Full names in the channel list when there is room, small icons for muted microphone and headphones, and a notice when a room is recorded. The first load is 207 KB instead of 639.
- **Settings** — Clearer navigation, sliders and microphone test button, rounded controls and subtle Respond-red highlights. Fits the standard window.
- **Shortcuts** — Click to learn independent Mic Mute and Speaker Mute keys, keyboard combinations and mouse buttons 3–5. Windows global shortcuts work across applications; bare mouse bindings also work while game modifiers are held. Settings remember keys and reject conflicts.
- **Mini** — Expand opens Standard on the first click, including when Windows changes focus during the handoff.
- **Privacy** — Removed central diagnostic requests. External image previews require a click; uploaded and node-hosted images still load automatically. Updated Norwegian and English notices.

<h2><img src="assets/section-titles/week-14-20-december.svg" alt="14–20 December 2026 · 0.5.57–0.5.96"></h2>

- **Voice and Mini** — Mini remembers an early Expand click while Standard is closing. The Windows receiver adapts to repeated network delays and shortens the buffer again when arrivals stabilize. Native voice in Mini, reconnect after brief network loss, faster channel switching, and PTT or voice activation while a game is focused. Windows Mini lights up while PTT is held, moves by dragging its controls, and reuses the active session on repeated launch. Two installed Windows clients verified that speech reached the receiver after switching between Sound BlasterX G6 and Realtek with Respond in the background, using both PTT and voice activation. The selected mode persisted after restart. Individual voice volume saves automatically and every participant can be muted locally with a right-click.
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
- **Security** — Updated WebRTC and desktop framework dependencies. Update both the Windows app and server node.

## Earlier 0.5 releases

- **0.5.21–0.5.36** — Camera and screen sharing together, separate share volume, remembered headsets, chat improvements, and reconnect handling.
- **0.5.10–0.5.20** — Resizable Standard and Plus, separate microphone and headphone mute, webcam selection, and server administration controls.
- **0.5.0–0.5.9** — Initial Mini, Standard and Plus modes with voice, channels, chat, polls, Ro+ microphone filtering and Windows/Linux downloads.

[All available releases](https://github.com/qeamer/Respond/releases)
