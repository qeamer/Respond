# Changelog

[Download Respond](https://github.com/qeamer/Respond/releases/latest) · [Roadmap](ROADMAP.md) · [Benchmarks](benchmarks/README.md)

## 0.5.46 · 12 December 2026

Your camera now floats over your shared screen in Standard and Plus. Move it out of the way, or hide it with the arrow. Respond stays visible when you start sharing on Windows.

## 0.5.45 · 12 December 2026

The Windows screen picker now opens in the middle of your display. When you hide your camera during a share, the arrow to bring it back stays at the bottom in Standard and Plus. We also fixed the broken arrows next to saved servers and channel members.

## 0.5.44 · 12 December 2026

The plus sign at sign-in now carries a slow red echo. The wordmark glows softly and the Connect button picks up the same red. The animations stop once you sign in and respect reduced motion.

## 0.5.43 · 12 December 2026

Settings now load the first time you open them. Your saved mic and volume settings still apply as soon as you connect.

When you switch to Mini, Respond clears the hidden channel and member lists and pauses call diagnostics. Expand the window and they come back. We still want to hear how the switch sounds to someone on the other end of a call.

We tested the Windows update from 0.5.42. The app restarted on 0.5.43, and a clean install recovered the same nickname and role from a saved recovery file.

## 0.5.40–0.5.42 · 11 December 2026

**Your nickname.** Windows reminds you to save a recovery file. It can also help you get your nickname back if Windows can no longer read the old device key. We tested the update from 0.5.41 to 0.5.42 and recovery after a clean install. [How to keep your nickname](README.md#keep-your-nickname)

**Your microphone.** Audio settings have clearer device names and red level meters. Recognized built-in laptop mics start at 30% sensitivity. Change it once and Respond remembers it for that mic. Call diagnostics now follow the active audio connection as people join or leave.

**Screen sharing.** Choose **Source** to share at your screen’s own resolution, with a target of 30 fps. In our test the viewer received 1080p and 1440p at 29.9 fps, and 4K at 18.9 fps. [Screen sharing results](benchmarks/README.md#source-screen-sharing)

**Mini and private chat.** Switching to Mini keeps voice connected and stops your camera and screen share. Updated nodes also pause incoming video and shared audio. Click an online nickname to send an encrypted message. Both people and the node need 0.5.40 or later for automatic key exchange.

## 0.5.37–0.5.39 · 10 December 2026

Saved servers are together in the sign-in menu. From 0.5.39, you can save a single-use recovery code to disk and use it after reinstalling on a node that supports recovery.

Screen shares open in fullscreen. You can move or hide the cameras and collapse the participant list. We also fixed window restore and the camera preview, tidied up Plus and updated translations.

Channel chat shows who connects, who arrives in your channel and who moved you. The default rooms are called Room.1 through Room.4. Pinned posts show who wrote them, and you can follow their links with the keyboard.

## Earlier in 0.5

**0.5.21–0.5.36 · 6–7 December.** Share your screen and camera together, open the share fullscreen and adjust its sound separately from voice. Respond remembers your headset, groups duplicate Windows devices and can restore incoming voice after a reconnect. Chat gained screenshot paste, clearer pins and message rate limits.

**0.5.10–0.5.20 · 6 December.** Standard and Plus became resizable. You could enlarge a share, choose a webcam and keep your own preview visible. Mic and headphone mute became separate controls. Respond began preferring headsets for voice and remembering the installer language. Admins gained ban and file controls.

**0.5.0–0.5.9 · 5–6 December.** The first builds had Mini, Standard and Plus, with voice, channels, chat and polls. Ro+ filtered the mic before Opus encoding, and each nickname had its own credentials. Downloads included Windows, a dedicated Linux node and an Android launcher preview. The browser client also ran on Ubuntu.

[Current and previous downloads](README.md#downloads)
