# Changelog

## 0.5.38 · 2026-12-10

- Windows users on 0.5.37 can now receive the simplified saved-server sign-in via the built-in updater. Verified the public update manifest, version comparison and installer download using the client updater.

## 0.5.37 · 2026-12-10

- Refreshed Windows installer and Linux node packages. Windows sign-in now has a fixed 360 × 610 layout and a single server menu with a remove (×) control beside each saved entry. Open links from pinned posts and replies, and use Back to return keyboard focus to the selected post.
- Already using 0.5.37 on Windows? Run the [refreshed installer](https://github.com/qeamer/Respond/releases/download/v0.5.37/Respond-Setup-0.5.37.exe?revision=edb57f1578) to get this revision. Earlier versions can use the built-in updater.

- Watch a shared screen inside Respond or in fullscreen. Drag your own camera or another participant’s camera over the share, or move a focused camera with the arrow keys. One control hides or restores all camera overlays.
- Collapse the participant list and the names beside channels. Chat shows who connects or disconnects, arrivals in your current channel, and who moved you.
- Default rooms are now Room.1 through Room.4. Custom room names are preserved. Pinned messages show their author. The title bar, settings text and Plus window width have been updated.
- Camera dragging now updates the overlay position at most once per animation frame. A local Edge test with a simulated 1080p share and two camera overlays recorded zero layout recalculations during dragging.


## 0.5.21–0.5.36 · Audio, camera and screen sharing

**Camera and screen sharing**

- Mini, Standard and Plus show the centered Respond logo. Keyboard focus has a bright outline on toolbar controls.
- Updated servers pause chat for one minute when someone sends more than eight messages in five seconds.
- Share your camera and screen at the same time.
- Adjust each screen share’s volume independently of voice when the source includes audio. Both clients and the server need 0.5.36 or later.
- Turn off your camera and its tile disappears for viewers while your screen share continues.
- Open a shared screen in a separate window and switch that window to full screen.

**Voice and audio devices**

- After a reconnect, Respond checks incoming voice and can restore it in the current channel.
- Automatic microphone selection works again after restarting Respond.
- Respond remembers your headset.
- Windows microphone and speaker lists group duplicate entries for the same device.
- Only the name of the active speaker glows red.
- See when another participant mutes their microphone or headphones.

**Chat and interface**

- Paste screenshots into channel chat or private messages.
- Chat messages stay visible below a pinned note in compact windows.
- Hide the Files panel in Plus.
- Joining a server opens the channel directly.
- Settings show the installed client version.
- Pokes fade out after seven seconds.

## 0.5.10–0.5.20 · Calls, windows and moderation

**Calls and windows**

- Resize the Standard and Plus windows.
- Click a shared screen to enlarge it.
- Keep your own preview beside incoming video.
- Choose which webcam to share.
- Mute your microphone and headphones independently.
- Automatic microphone selection prefers a headset over a webcam.

**Installation and moderation**

- Windows remembers the language selected in the installer.
- Install the next build with the update button.
- Channel invitations open inside Respond.
- Administrators can manage bans and shared files.
- Each sender can send one poke per hour.

## Earlier 0.5 updates · Accounts and channels

Respond remembers your nickname on a trusted PC. Channel headings follow the selected channel, and administrators can assign or revoke moderator access.

## Respond 0.5 · 5 December 2026

First public release. Choose Mini for a slim gaming overlay-style voice bar, Standard for channels and chat, or Plus for shared screens, video and polls.

- Ro+ processes microphone audio on the client before Opus encoding. The node forwards voice packets.
- Nicknames are protected by personal credentials. Save the recovery code for another device. On a trusted PC, Respond can remember your server.
- Channel selection works with the mouse, Enter or Space and keeps keyboard focus. Chat supports pinned messages, direct messages and image previews.
- Plus-key shortcuts control the actual outgoing microphone track and playback volume. Windows users can enable separate shortcuts while a game has focus.
- Windows installer, Ubuntu browser client, dedicated Linux node and Android launcher preview are available with SHA-256 checksums.

[Download Respond 0.5](https://github.com/qeamer/Respond/releases/tag/v0.5.0) · [Measurements](benchmarks/README.md)
