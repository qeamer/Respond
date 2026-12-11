# Roadmap

## Next up

| Priority | Work | Acceptance check |
| --- | --- | --- |
| 1 | **Keep a nickname through restart and reinstall** | Restart a remembered Windows client. Restore a fresh profile from a saved file. Verify the original user ID, role and visible channel history. [Recovery checks](#nickname-recovery) |
| 2 | **Incoming voice after microphone mute** | On two installed Windows clients in one channel, repeat **+M** mute and unmute. The listener must hear the other person throughout, including after reconnect. |
| 3 | **Voice latency and network ping** | Repeat the microphone-to-headset measurement under game load, then compare independent home connections. Keep physical delay, network round-trip time and the receive buffer separate. [Measurement plan](#voice-latency-and-network-ping) |
| 4 | **Screen sharing with sound** | On two installed Windows clients and an updated server-node, verify that the viewer hears the shared source and can adjust or mute it while voice stays at the same level. |
| 5 | **Three homes, three simultaneous shares** | Run a 10-minute call with three installed Windows clients on different home networks. Each speaks and shares. Use Source at 1080p, 1440p and 4K where the hardware permits. [Group call checks](#group-calls) |

### Nickname recovery

- **Same PC.** Sign in with Remember me enabled, quit the installed app and reopen it. Check the same server and account, including on a compatible older server-node without recovery codes.
- **Installer regression.** Repeat the published Windows update and recovery test for each release, keeping a copy of the server database and the recovery file outside the deleted client profile.
- **Backup before it is needed.** Offer an unobtrusive reminder on a trusted Windows device. Close it or save the file, restart and check its state separately for two servers. Exercise cancel, write failure and replacement of an unused code.
- **Another signed-in device.** Approve a new desktop from the browser, restart the desktop and rejoin. A shared server password alone must never grant access to a reserved nickname. Explain the available options when the user has lost every device and the recovery file.
- **Trusted devices.** The current recovery flow keeps the original device key and one recovered-device key per nickname. Test recovery on a third device and which sessions can return. Design a device list with individual revocation before extending this to several recovered devices.

### Voice latency and network ping

- **Physical audio.** Keep Ro+ at 8 ms. Repeat the idle G6 measurement during a real game on the same setup. Compare microphone-to-earcup median and upper-tail delay. Change one of capture, playback or Opus configuration at a time. Check word starts, dropouts and CPU before adopting a faster setting. [Idle baseline](benchmarks/README.md#microphone-to-headset)
- **Network route.** Across three home connections, record median and 95th-percentile RTT to the server-node on the selected WebRTC route. Record direct or relay, packet loss, jitter, receive-buffer delay and concealed samples during voice, screen sharing and a reconnect. Compare a wired and Wi-Fi run on the same connection before attributing delay to the server-node.
- **Microphone selection and speech quality.** Unplug and reconnect a recognized headset with a webcam attached. Repeat after Windows sleep and with a manually selected USB audio interface. Verify the actual mic at the receiver. Blind-compare keyboard clicks, coughing, sniffing, and quiet *t* and *k* sounds with Ro+ on and off. For desk-mic room reflections, compare real near and far speech at matched levels before offering a per-microphone setting.

### Group calls

For all six incoming screens, record source and decoded dimensions, frame rate, bitrate, packet loss and freezes. Inspect motion and small text in Standard, Plus and fullscreen. Reconnect one client, time recovery of voice and video, and check both mute controls. Record server-node CPU and RAM. [720p baseline](benchmarks/README.md#three-concurrent-screen-shares) · [Single-share Source results](benchmarks/README.md#source-screen-sharing)

## After that

- **Mini during a real match.** Repeat the same game scene with Respond closed and in each mode. Report average FPS, 1% lows, CPU and RAM with the hardware, settings and call conditions.
- **Windows installation and updates.** Work toward publisher signing. Verify update, exit and relaunch from the previous installed client, preservation of the nickname and saved server, clean uninstall and recovery from an interrupted download.
- **Server-node upgrades and self-hosting.** Test on a fresh headless Ubuntu host. Back up and restore an existing database, check integrity and retained identities, then verify the deployed version and recovery support. Measure idle and active-call CPU and memory.
- **Mobile and Linux calls.** Test microphone selection, camera and reconnects on Ubuntu desktop, Android phones and iPhones. Check screen locking, installation, push-to-talk and voice activation on physical phones.
- **Shareable call diagnostics.** Let testers preview and export timing and packet counters. Exclude addresses, nicknames, credentials, messages and audio from exported reports.
- **Plus and server tools.** Turn poll results into decisions and follow-up tasks. Explore opt-in, read-only server status for owners with revocable access.

## Verified milestones

| Date | Result |
| --- | --- |
| 11 December 2026 | The published Windows 0.5.41 installer updated at sign-in and relaunched as 0.5.42. After native recovery-file export, uninstall, removal of test profile data and a clean 0.5.42 installation, the code restored the original user ID, nickname and role. The shared password alone was rejected. A further restart rejoined the account without the code. |
| 11 December 2026 | An installed Windows 0.5.40 client updated at sign-in, relaunched as 0.5.41 and exposed Source. The production server-node upgraded after a verified SQLite backup. Integrity and row counts were checked across all 17 tables. |
| 11 December 2026 | The Windows app exported a code through the native Save dialog. A clean client profile was denied with the server password alone, then used that file to recover the original ID, nickname and role. After a full app restart, the saved server reopened the same account without re-entering the code. A server test verified retained channel history. Client regressions cover an unreadable key and a lost login response. |
| 11 December 2026 | In development, the Windows backup reminder opens the recovery controls and stays hidden in Mini. A desktop-interface test checked cancellation, successful save feedback, restart and separate reminder state per server and account. |
| 11 December 2026 | The first physical microphone-to-headset idle test recorded a median of 189.92 ms over a local server-node. [Setup and control measurement](benchmarks/README.md#microphone-to-headset) |
| 11 December 2026 | In development, call diagnostics use the selected audio route for RTT and track receive-buffer, loss and concealment counters per stream as people join or leave. Tested with a simulated route change and two local clients. |
| 11 December 2026 | In development, the Plus title-bar logo stayed centered and clear of toolbar controls across seven widths from 300 to 1320 px. Windows package verification is pending. |

[Released changes](CHANGELOG.md) · [Benchmarks](benchmarks/README.md)
