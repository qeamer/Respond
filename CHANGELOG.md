# Changelog

## 0.5.26 · Windows

Open a shared screen in a separate window. Audio settings now show the Ro+ Focused Voice logo and group Windows aliases for the same microphone.

## 0.5.25 · Windows

Connecting to a server now opens the channel without a release-notes dialog.

## 0.5.24 · Windows

Compact chat keeps messages visible beneath a pinned note. The update and upload icons are easier to see. Respond now requests microphone audio with echo cancellation off.

## 0.5.23 · Headset recovery and audio status

- A red cross beside a channel nickname indicates muted headphones. The quieter poke fades out at seven seconds. Audio settings show the active microphone. When the active input ends, Respond tries to recover the same microphone after it reconnects.

## 0.5.22 · Clipboard images and headset selection

- Paste a screenshot in channel chat or a private message, then press Enter to send or Escape to discard (updated server required). Recognize Logitech G Pro microphones and recover a selected microphone by its saved device name after an ID change. The poke sound now fades out at nine seconds.

## 0.5.21 · Channel mute indicators

- See separate muted microphone and headset indicators beside a channel member. Update both clients and the dedicated server for shared mute status.

## 0.5.20 · Window dragging and screen layout

- Standard keeps the previews next to incoming shares with a narrow gutter. Plus gives your preview more room while prioritizing incoming video. Windows tracks title-bar drags locally without repeated web requests.

## 0.5.19 · Channel invitations

- Channel invitations now open in Respond. Repeated invitations leave the current dialog in place so you can join or cancel.

## 0.5.18 · Channel permissions, updates and media

- Channel creation and removal are admin-only. Members and moderators no longer see channel administration in the context menus.
- Manual update checks show the available Windows version. Select the button again to install.
- Standard shows your local camera and screen previews side by side while watching others. Starting a camera or share can notify others in the channel when both clients and the server run this release.
- Windows title-bar dragging sends fewer window operations.

## 0.5.17 · Mute controls and screen sharing

- Use the microphone and headset icons beside your nickname to mute either independently. A red glow and a diagonal stroke show which control is muted. Unmuting playback restores your listening volume.
- Plus gives screen sharing more room above the files. When teammates share, their screens take priority and your own preview shrinks to a thumbnail.

## 0.5.16 · Window sizing and screen preview

- Resize Standard and Plus by dragging a border, or double-click the title bar to maximize. Monitor sharing shows a live local preview and Respond stays visible in Windows screenshots.

## 0.5.15 · Audio devices and language

- Recognize more headset and sound card microphone inputs, including Sound BlasterX G6. Show Ban only to eligible server roles. Respect the Windows installer language on startup.

## 0.5.14 · Window and file controls

- Drag the title bar to move the window. Administrators can remove individual shared files with an in-app confirmation. Automatic microphone selection recognizes more headset models.

## 0.5.13 · Headset microphones

- Automatic voice input prefers a recognizable headset over a webcam microphone. Manual microphone selection stays in effect across launches.

## 0.5.12 · Camera selection

- Pick your webcam before sending video. Respond remembers the last camera you used on this device.

## 0.5.11 · Server moderation

- Administrators can review persistent account bans and restore access in the admin panel.
- Each person can send one Pling per hour across the server.
- The screen-sharing toolbar action now reads Stop sharing while active.

## 0.5.10

- Click a shared screen to enlarge it within Respond. Incoming shares take priority over your own preview.
- The ban control is restricted to administrators and owners for eligible targets.
- Pling is limited to once per sender every 20 minutes, including across reconnects.
- Browser-to-desktop account linking and administrator file deletion.


## 0.5.9 · Windows and dedicated server

Channel headings follow the selected channel. Mode controls are easier to see, user rows stay in place during dragging, and server administrators can assign or revoke moderator access.

## Windows updates through 0.5.6

Respond remembers your nickname on this PC. You can show the server password while joining. On a new device, a reserved nickname opens a separate guest account with its own inbox and permissions.

## Respond 0.5 · 5 December 2026

First public release. Choose Mini for a slim gaming overlay-style voice bar, Standard for channels and chat, or Plus for shared screens, video and polls.

- Ro+ processes microphone audio on the client before Opus encoding. The node forwards voice packets.
- Nicknames are protected by personal credentials. Save the recovery code for another device. On a trusted PC, Respond can remember your server.
- Channel selection works with the mouse, Enter or Space and keeps keyboard focus. Chat supports pinned messages, direct messages and image previews.
- Plus-key shortcuts control the actual outgoing microphone track and playback volume. Windows users can enable separate shortcuts while a game has focus.
- Windows installer, Ubuntu browser client, dedicated Linux node and Android launcher preview are available with SHA-256 checksums.

[Download Respond 0.5](https://github.com/qeamer/Respond/releases/tag/v0.5.0) · [Measurements](benchmarks/README.md)
