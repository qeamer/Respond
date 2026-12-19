# Changelog

[Download Respond](README.md#downloads) · [Roadmap](ROADMAP.md) · [Benchmarks](benchmarks/README.md)

Group every release from the same calendar week in one section. Add new versions under that week instead of creating repeated date sections.

## Week of 14 December 2026

### 19 December

#### ![0.5.84](assets/releases-0.5.84.svg)

- **Windows voice** — Native voice is back. Versions 0.5.82 and 0.5.83 were built without it and used WebView audio. Update to 0.5.84.

#### ![0.5.83](assets/releases-0.5.83.svg)

- **Chat** — Pinned messages use a pushpin icon, and the header buttons sit closer together. Minus and plus resize the chat in larger steps.
- **Mini** — The R in the logo turns red while you speak.

#### ![0.5.82](assets/releases-0.5.82.svg)

- **Channel switching** — Windows Standard and Plus open a channel the moment you click it. Voice keeps its connection, and an active camera or screen share moves with you without restarting.
- **Settings** — Space no longer reopens Settings after you opened and closed it with the mouse.
- **Server hosts** — [Update the node](HOSTING.md) to 0.5.82 for the faster switching. Older nodes still work and switch as before.

#### ![0.5.81](assets/releases-0.5.81.svg)

- Toolbar icons, labels and borders now use the same Respond red as the mode underline. Pressed and active controls use a slightly brighter red.

#### ![0.5.80](assets/releases-0.5.80.svg)

- **Windows updates** — Follow installation progress and restart even when a separate test copy is running in another folder. Downloads started from 0.5.80 onward also show a red progress bar.
- **Sign-in** — The wordmark glows again. A light moves across the plus sign unless reduced motion is enabled.

#### ![0.5.79](assets/releases-0.5.79.svg)

- **Windows voice** — Switch modes during a call. Mini closes WebView2 while native audio continues. Standard and Plus use WebView2 for camera and screen sharing.
- **Server hosts** — [Update the node](HOSTING.md) to 0.5.79 or later for video with these Windows clients.

#### ![0.5.78](assets/releases-0.5.78.svg)

- Windows Standard and Plus check for updates at startup and while connected. The update button has a clearer arrow. Desktop channel names use 10 px text and usernames use 9 px.

#### ![0.5.77](assets/releases-0.5.77.svg)

- Windows Mini retries when the connection closes without a status code. Standard shows the Meeting channel, desktop channel rows are more compact, and screen sharing loads two previews at a time. Chat follows incoming images as they load.

#### ![0.5.76](assets/releases-0.5.76.svg)

- Windows Standard and Plus have in-app camera and screen pickers with window previews for screen sharing. Channel changes reuse the playback device, and Mini resets its reconnect delay once voice returns.

#### ![0.5.75](assets/releases-0.5.75.svg)

- Windows Mini automatically reconnects to the same voice channel after an interrupted connection. A two-client internet test confirmed that speech returned without a click.

#### ![0.5.74](assets/releases-0.5.74.svg)

- **Channel switching on Windows.** Standard and Plus now move the native voice connection with the channel selection and refresh the chat history.
- **Push-to-talk and voice activation.** Respond applies your saved PTT key and input mode at sign-in. Both modes were tested with a game in focus before and after a channel change.

#### ![0.5.73](assets/releases-0.5.73.svg)

- **Voice on Windows.** Mini keeps the native voice connection running while the desktop view closes. Expand into Standard or Plus during a call. Microphone and speaker selection are independent.
- **Camera and screen sharing.** Share a game window with its audio. Screen sharing defaults to 1440p at 30 FPS, with 1080p and 4K options. Camera playback holds the last complete picture while recovering from packet loss.
- **Server-node.** Hidden video streams can pause for individual viewers while voice continues.

### 18 December

#### ![0.5.72](assets/releases-0.5.72.svg)

- **Windows Mini.** Click the R to connect, disconnect or switch favorites. Press Enter to choose the highlighted server. You can still drag the R to move Mini. It lights up when you speak.
- **Window switching.** Mini draws its controls before the main window hides. The menu now responds to Enter even after switching servers.
- **Other platforms.** This release also packages the Linux clients, server and Android launcher. iPhone users get the web client from their updated server.

### 17 December

#### ![0.5.67–0.5.71](assets/releases-0.5.67-0.5.71.svg)

- **0.5.71 · Smaller Mini bar on Windows.** Mini opens in the center of your Respond window. Drag the **R** to move it. The bar stays where you put it when you switch modes, until you quit Respond.
- **0.5.70 · Windows Mini.** Switch between Mini, Standard and Plus during a call. The native Windows bar gives you push-to-talk, voice activation, mic and speaker controls. On compatible default outputs, incoming speech uses a short adaptive buffer and shared WASAPI playback.
- **Mobile and server.** Talk mode and camera controls are easier to reach. Respond warns you if the camera starts without sending video. The node forwards voice and speaking updates more efficiently, checks current admin permissions and includes a [Linux installer](HOSTING.md#set-up-a-private-node-on-linux-x64).
- **0.5.69 · Plus and chat.** Create tasks, polls and decisions in each channel. Authors and admins can edit or delete entries. Editing a poll resets its votes. Update the node and client together. Chat height now changes in 30 px steps.
- **0.5.68 · Notifications.** Softer sounds for connections, errors, private messages, cameras and screen sharing. Chat and Pling pling! keep their usual levels.
- **0.5.67 · Chat images.** The paperclip sends selected images immediately. Pasted images wait for confirmation. Hover to enlarge a thumbnail. A short chime announces each new batch when sounds are on.

### 16 December

#### ![0.5.57–0.5.66](assets/releases-0.5.57-0.5.66.svg)

- **Chat images.** Use the paperclip to preview an image before sending. Hover over a thumbnail to enlarge it. Chat expands into unused space below the channels.
- **Plus.** The channel list is now 240 px wide, giving video and files 60 px more room. Standard stays at 300 px.
- **Windows.** Fixed a crash when selecting a file in **Files → Upload**. Cancelling the screen picker keeps Respond on the same monitor.
- **Screen sharing.** Share right after joining at up to 1440p and 30 fps by default. Right-click to switch sources, hide your preview or adjust someone else’s stream volume. Missing video reconnects automatically.
- **Game audio.** Share the game window and select window audio when available. Full-screen sharing leaves out system audio to prevent echo.
- **Cameras and layout.** Move, resize or pop out either camera. Drag the divider between two shares to adjust your view. Double-click to reset it. Camera and sharing alerts are quieter.
- **Chat and privacy.** Private messages stay masked and unread by default while sharing. Clear local channel history without losing pins, or remove a private conversation on this device.
- **Interface.** Lighter panels, clearer icons and a paperclip for attachments. Quiet chat notices show arrivals and departures in all eight languages.

## Week of 7 December 2026

### 13 December

#### ![0.5.54–0.5.56](assets/releases-0.5.54-0.5.56.svg)

Noise suppression now has one switch. Turn it off to bypass both Ro+ and the extra filter. The microphone filter now fades out more gently after quiet speech to help keep word endings clear. Ro+ stays at 8 ms.

Respond recognizes more headsets and built-in microphones. If a saved speaker gets a new device ID, Respond can find it again by its unique name.

When packets go missing, Respond lowers the microphone bitrate to keep voice flowing. After 30 seconds of low loss, it restores your chosen rate.

### 12 December

#### ![0.5.43–0.5.53](assets/releases-0.5.43-0.5.53.svg)

![Screen sharing](assets/topic-screen-sharing.svg) Open the dark quality menu at the bottom right of your shared screen to switch between 1080p, 1440p and 4K while sharing. The menu skips resolutions above the selected source. Files closes when sharing starts. Your camera floats over the shared screen in Standard and Plus. Drag the top-left or bottom-right corner of a camera preview to resize it. Drag the picture itself to move it. Use the arrow to hide it. On Windows, resizing pauses while you choose a screen. The picker opens in the middle of the display and Respond stays visible when sharing starts.

Sign-in failures now include a health link and copyable support details. Voice gets higher sending priority than screen video. Respond retries audio routing when devices return or the call window resumes.

Windows supports vertical edge snapping. The minimize button shows a proper minus sign again. Linux launchers open a separate window in supported browsers.

Playing a game or typing in another Windows app now counts as activity. After an hour away, Respond moves you to AFK and mutes your mic and speakers. Your previous mute settings return when you leave AFK.

**Security.** We updated Pion WebRTC and Wails. Update your Windows app and server-node to get both fixes.

![Mini and sign-in](assets/topic-mini-and-sign-in.svg) Mini clears hidden lists and pauses call diagnostics and visual meters while your voice stays connected. Settings load when you first open them. Your saved mic and volume settings apply as soon as you connect.

The sign-in logo has a soft red echo that stops when you connect and respects reduced motion. Saved servers and channel members have clearer arrows. We also tested Windows updates and nickname recovery after a clean install.

### 11 December

#### ![0.5.40–0.5.42](assets/releases-0.5.40-0.5.42.svg)

![Your nickname](assets/topic-your-nickname.svg) Windows reminds you to save a recovery file. It can also help you get your nickname back if Windows can no longer read the old device key. We tested the update from 0.5.41 to 0.5.42 and recovery after a clean install.

![Your microphone](assets/topic-your-microphone.svg) Audio settings have clearer device names and red level meters. Recognized built-in laptop mics start at 30% sensitivity. Change it once and Respond remembers it for that mic. Call diagnostics now follow the active audio connection as people join or leave.

![Screen sharing](assets/topic-screen-sharing.svg) Choose **Source** to share at your screen’s own resolution, with a target of 30 fps. In our test the viewer received 1080p and 1440p at 29.9 fps, and 4K at 18.9 fps. [Screen sharing results](benchmarks/README.md#source-screen-sharing)

![Mini and private chat](assets/topic-mini-and-private-chat.svg) Switching to Mini keeps voice connected and stops your camera and screen share. Updated nodes also pause incoming video and shared audio. Click an online nickname to send an encrypted message. Both people and the node need 0.5.40 or later for automatic key exchange.

### 10 December

#### ![0.5.37–0.5.39](assets/releases-0.5.37-0.5.39.svg)

Saved servers are together in the sign-in menu. From 0.5.39, you can save a single-use recovery code to disk and use it after reinstalling on a node that supports recovery.

![Screen shares open in fullscreen](assets/topic-screen-shares-open-in-fullscreen.svg) You can move or hide the cameras and collapse the participant list. We also fixed window restore and the camera preview, tidied up Plus and updated translations.

Channel chat shows who connects, who arrives in your channel and who moved you. The default rooms are called Room.1 through Room.4. Pinned posts show who wrote them, and you can follow their links with the keyboard.

## Earlier in 0.5

**0.5.21–0.5.36 · 6–7 December.** Share your screen and camera together, open the share fullscreen and adjust its sound separately from voice. Respond remembers your headset, groups duplicate Windows devices and can restore incoming voice after a reconnect. Chat gained screenshot paste, clearer pins and message rate limits.

**0.5.10–0.5.20 · 6 December.** Standard and Plus became resizable. You could enlarge a share, choose a webcam and keep your own preview visible. Mic and headphone mute became separate controls. Respond began preferring headsets for voice and remembering the installer language. Admins gained ban and file controls.

**0.5.0–0.5.9 · 5–6 December.** The first builds had Mini, Standard and Plus, with voice, channels, chat and polls. Ro+ filtered the mic before Opus encoding, and each nickname had its own credentials. Downloads included Windows, a dedicated Linux node and an Android launcher preview. The browser client also ran on Ubuntu.

[All available releases](https://github.com/qeamer/Respond/releases)
