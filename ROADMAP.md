# Roadmap

## Next up

| Priority | What we want to prove |
| --- | --- |
| Incoming voice after microphone mute | A listener lost incoming voice after using **+M** to mute and unmute their microphone. Switching channels restored the sound. Fix and test with two installed Windows clients: the listener should hear the other person throughout repeated mute cycles in the same channel. |
| Screen sharing with sound | A viewer reported receiving a shared screen without sound. Reproduce with two installed Windows clients and an updated server. Verify that the viewer hears audio from the shared source and can adjust or mute it while the speaker’s voice stays at the same level. |
| Group calls that hold up on home connections | Run a 10-minute Helsinki call with three installed Windows clients on three separate home internet connections. All three speak and share simultaneously. Select Source in each client and share 1080p, 1440p and 4K across the three senders where hardware permits. Record source dimensions and actual received resolution, decoded fps, bitrate, packet loss and freezes for each of the six incoming screens. Check small text and motion in Standard, Plus and fullscreen. Reconnect one client and time recovery of voice and picture. Check both mute controls and record server CPU and RAM. Compare with the [single-share Source measurements](benchmarks/README.md#source-screen-sharing-on-helsinki) and the [720p Helsinki run](benchmarks/README.md#three-concurrent-screen-shares-on-helsinki). |
| Mini during a real match | Repeat the same PUBG scene with Respond closed and in each mode. Publish average FPS, 1% lows, CPU and RAM with the hardware, settings and call conditions. |
| Same PC after restart | With Remember me enabled, sign in, quit the Windows app completely and reopen it on the same server. Rejoin with the original nickname and user ID, including on a compatible node without recovery codes. Check this in the packaged Windows client. |
| Fresh installation with a saved code | Save the recovery file from the desktop app, then restore into a clean profile using the same nickname, the saved code and the current server password. Verify the same role and previously visible messages after restart. The server-side identity and history regression passes. The packaged Windows file-to-sign-in flow still needs a full run. |
| Browser-to-desktop approval | Approve the desktop client from an existing browser session and confirm it keeps the same account. Verify that the server password alone cannot claim a reserved nickname. |
| Ro+ speech quality | Compare the same recordings with the filter on and off. Listen for background noise during speech, keyboard clicks and sniffing, and check that quiet word endings and consonants survive. Measure added latency alongside the listening results. |

## After that

- **Audio that recovers when a device changes.** Validate headset recovery in a live two-PC call with a physical Logitech G Pro and a webcam attached. Check mute at the receiver during USB disconnect, reconnect and Windows sleep/wake.
- **A smoother install and update.** Work toward Windows publisher signing. For each release, launch the previous installed Windows client at sign-in and verify it fetches the update, exits, relaunches from the same installation and exposes the new feature. Check that the saved server and nickname survive. Interrupt a download and verify the existing install still launches and retries. Also test clean installation and uninstall.
- **Check the deployed node after each release.** Compare the public release version and recovery capability with the expected values. Test upgrading a copy of an existing database and restoring a backup before rolling out a migration.
- **Self-hosting on Ubuntu Server.** Test the instructions on a fresh machine without a GUI, from first launch through upgrade and backup restoration. Publish idle and active-call CPU and RAM figures with participant counts.
- **Calls away from Windows.** Test microphone selection, camera and reconnects on Ubuntu desktop and physical Android phones. Evaluate iPhone support with real calls, including what happens when the screen locks.

## Verified in production · 11 December 2026

- The installed Windows 0.5.40 client updated at sign-in and relaunched as 0.5.41. The restarted client served the Source setting. Helsinki also upgraded to 0.5.41 after a verified SQLite backup. Integrity and row-count checks covered all 17 tables.

## Completed in development · 11 December 2026

- **Plus title-bar logo.** Verified after switching from Standard and resizing from 300 to 1320 px across seven widths. The logo stayed centered in the title bar and clear of the toolbar actions. Awaiting the next Windows package.
- **Recovery regression.** The server test restores the original user ID, nickname, role and visible channel message after a database restart. It also checks that the server password alone cannot claim the account.

## Longer-term ideas

- **Plus meeting follow-up.** Turn a poll result into a recorded decision, assign a follow-up task and find both in the channel a week later.
- **Opt-in call diagnostics.** Use WebRTC getStats() to show received audio packets, packet loss and jitter across mute and reconnect events. Let the tester preview the report and choose whether to export it. Keep voice, messages and credentials out of the report.
- **Scoped automation for server owners.** Explore an opt-in MCP integration, starting with read-only server status. Give owners control over access and revocation.

Priorities may change with testing. See the [changelog](CHANGELOG.md) for shipped features.
