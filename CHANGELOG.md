# Changelog

## Respond 0.5

[Download the latest release](https://github.com/qeamer/Respond/releases/latest) · [Benchmarks](benchmarks/README.md) · [Roadmap](ROADMAP.md)

### 0.5.37–0.5.43 · Screen sharing, sign-in and chat

**10–12 December 2026** · Current release **0.5.43**

**0.5.43.** Settings now load the first time you open them. In Mini, Respond clears the hidden channel and member lists and pauses call diagnostics until you expand the window. A two-person listening test during mode changes is still pending.

**0.5.42.** Windows reminds you to save your nickname recovery file and can recover even if the old device key is unreadable. Call diagnostics follow the active audio route when participants join or leave. Audio settings use clearer device names and red meters. Recognized built-in laptop microphone arrays start at 30% voice activation sensitivity, with manual sensitivity saved per microphone.

**Windows release test.** An installed 0.5.41 client updated automatically and relaunched as 0.5.42. After uninstalling and clearing its profile, the newly installed app restored the same nickname and role from the saved recovery file.

**Screen and camera.** Choose **Source** to share at the original resolution with a target of 30 fps. The viewer decoded 1080p and 1440p at 29.9 fps and 4K at 18.9 fps in the server-node test. View shares in fullscreen, move or hide camera overlays and collapse the participant list. [Receiver measurements](benchmarks/README.md#source-screen-sharing)

**Voice and private chat.** Mini keeps voice connected and stops camera and screen capture. Updated server-nodes also pause incoming video and shared audio for Mini. Select an online nickname to start an encrypted private conversation. Automatic key exchange requires both clients and the server-node to run 0.5.40 or later.

**Nickname and sign-in.** The compact sign-in menu lists saved servers. From 0.5.39, save a single-use recovery code to disk to restore your nickname after a clean installation on a compatible server-node. [Keep your nickname](README.md#keep-your-nickname)

**Windows and channels.** These releases fixed window restore and camera preview, refined the Plus layout and updated translations. Channel chat shows connections, arrivals in your channel and who moved you. Pinned posts show their author and support links and keyboard navigation. Default rooms are named Room.1–Room.4.

| Released | Builds |
| --- | --- |
| 11 December | [0.5.42 · Recovery and audio](https://github.com/qeamer/Respond/releases/tag/v0.5.42) · [0.5.41 · Source sharing](https://github.com/qeamer/Respond/releases/tag/v0.5.41) · [0.5.40 · Voice-only Mini and private chat](https://github.com/qeamer/Respond/releases/tag/v0.5.40) |
| 10 December | [0.5.39 · Nickname recovery](https://github.com/qeamer/Respond/releases/tag/v0.5.39) · [0.5.38 · Sign-in update delivery](https://github.com/qeamer/Respond/releases/tag/v0.5.38) · [0.5.37 · Windows and channels](https://github.com/qeamer/Respond/releases/tag/v0.5.37) |

### Earlier in 0.5

| Versions | Released | Highlights |
| --- | --- | --- |
| **0.5.21–0.5.36** | 6–7 December 2026 | Share a camera and screen together, adjust shared audio separately from voice and open a share in its own fullscreen window. Respond remembers the headset, groups duplicate Windows devices and can restore incoming voice after a reconnect. Chat gained screenshot paste, clearer pins and message rate limits. |
| **0.5.10–0.5.20** | 6 December 2026 | Resize Standard and Plus, enlarge a shared screen, keep your own preview visible and choose a webcam. Microphone and headphone mute are independent. Automatic microphone selection prefers headsets. Windows remembers the installer language. Administrators gained ban and file controls. |
| **0.5.0–0.5.9** | 5–6 December 2026 | Mini, Standard and Plus debuted with voice, channels, chat and polls. Ro+ processes microphone audio on the client before Opus. Personal credentials protect nicknames. The first release included Windows, the Ubuntu browser client, the dedicated Linux server-node and an Android launcher preview. |

[All releases, installers and checksums](https://github.com/qeamer/Respond/releases)
