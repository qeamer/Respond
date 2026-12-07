# Changelog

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
