# Roadmap

## Next up

| Priority | What we want to prove |
| --- | --- |
| Incoming voice after microphone mute | A listener lost incoming voice after using **+M** to mute and unmute their microphone. Switching channels restored the sound. Fix and test with two installed Windows clients: the listener should hear the other person throughout repeated mute cycles in the same channel. |
| Screen sharing with sound | A viewer reported receiving a shared screen without sound. Reproduce with two installed Windows clients and an updated server. Verify that the viewer hears audio from the shared source and can adjust or mute it while the speaker’s voice stays at the same level. |
| Group calls that hold up on home connections | Have three installed Windows clients share at once. Resize Standard and Plus, focus each incoming screen and enter fullscreen. Both viewers should keep a stable picture. Repeat after a reconnect and check both mute controls. |
| Mini during a real match | Repeat the same PUBG scene with Respond closed and in each mode. Publish average FPS, 1% lows, CPU and RAM with the hardware, settings and call conditions. |
| A nickname that follows you | Make the move from browser to desktop easy. A tester should be able to approve the new client from the old one, keep their role and messages, and reconnect after a restart. A shared server password alone must never grant access to an existing identity. |
| Ro+ speech quality | Compare the same recordings with the filter on and off. Listen for background noise during speech, keyboard clicks and sniffing, and check that quiet word endings and consonants survive. Measure added latency alongside the listening results. |

## After that

- **Center the Respond logo in Plus mode.** In 0.5.39 the title-bar logo sits left of the window midpoint. Check that it stays horizontally centered across the full window when switching to Plus and when resizing it.
- **Audio that recovers when a device changes.** Validate headset recovery in a live two-PC call with a physical Logitech G Pro and a webcam attached. Check mute at the receiver during USB disconnect, reconnect and Windows sleep/wake.
- **A smoother install and update.** Work toward Windows publisher signing. Test a clean install, an interrupted update and uninstall. After an update, the same user should return to the same server.
- **Check the deployed node after each release.** Compare the public release version and recovery capability with the expected values. Test upgrading a copy of an existing database and restoring a backup before rolling out a migration.
- **Self-hosting on Ubuntu Server.** Test the instructions on a fresh machine without a GUI, from first launch through upgrade and backup restoration. Publish idle and active-call CPU and RAM figures with participant counts.
- **Calls away from Windows.** Test microphone selection, camera and reconnects on Ubuntu desktop and physical Android phones. Evaluate iPhone support with real calls, including what happens when the screen locks.

## Longer-term ideas

- **Plus meeting follow-up.** Turn a poll result into a recorded decision, assign a follow-up task and find both in the channel a week later.
- **Opt-in call diagnostics.** Use WebRTC getStats() to show received audio packets, packet loss and jitter across mute and reconnect events. Let the tester preview the report and choose whether to export it. Keep voice, messages and credentials out of the report.
- **Scoped automation for server owners.** Explore an opt-in MCP integration, starting with read-only server status. Give owners control over access and revocation.

Priorities may change with testing. See the [changelog](CHANGELOG.md) for shipped features.
