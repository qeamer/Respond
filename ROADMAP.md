# Roadmap

[Released changes](CHANGELOG.md) · [Benchmarks](benchmarks/README.md)

## Next up

1. **Keep your nickname.** Restart a remembered Windows client, then try a clean install with a recovery file. Check the nickname, user ID, role and channel history.
2. **Hear every word.** With two installed Windows clients on one node, have one person speak while switching Standard → Mini → Standard. Have the listener call out any missing syllable or click. Also repeat **+M** mute and unmute on the listener’s mic, in the same channel and after a reconnect.
3. **Measure voice delay during a game.** Repeat the headset test under load, then compare three home connections. [Voice test details](#voice-latency-and-network-ping)
4. **Hear a shared screen.** On two Windows clients and an updated node, let the viewer turn shared sound up, down and off. The speaker’s voice should stay at the same level.
5. **Share from three homes.** Spend ten minutes in a call with three Windows clients on different home networks. Everyone speaks and shares. [Group call details](#group-calls)

## Test notes

### Nickname recovery

- **Restart and reinstall.** Check Remember me on the same server, including an older compatible node without recovery codes. Repeat the Windows update and recovery test each release. Keep the database backup and recovery file outside the profile being removed.
- **Save the backup.** On two servers, try saving, cancelling and dismissing the reminder. Restart, check each account separately, then try a failed save and replacing an unused code.
- **Move to another device.** Approve a desktop from a signed-in browser and reconnect after restarting. Check that a shared server password alone cannot claim a nickname. Explain what options remain if all devices and the file are lost.
- **Manage trusted devices.** Today a nickname can have its original key and one recovered-device key. Try a third device and check which sessions can still return. Before expanding this, design a list where you can remove access one device at a time.

### Voice latency and network ping

Keep Ro+ at 8 ms. Use the same G6 setup in idle and during a game. Compare the typical mic-to-ear delay and the slower readings. Change one capture, playback or Opus setting at a time, then listen for missed word starts and dropouts and check CPU use. [Idle headset measurement](benchmarks/README.md#microphone-to-headset)

Across three home networks, measure typical and 95th-percentile round-trip times on the active route. Note whether it uses a relay. Track packet loss, jitter, receive-buffer delay and audio the receiver had to fill in. Repeat during a share and after reconnecting. Compare wired and Wi-Fi on the same connection.

Check which mic the listener actually hears after unplugging a headset, waking Windows and reconnecting a selected USB audio interface with a webcam attached. Compare the same speech with Ro+ on and off, listening for keyboard clicks, coughs, sniffing and quiet *t* and *k* sounds. For desk-mic echo, compare near and distant speech at the same playback level.

### Group calls

Try Source at 1080p, 1440p and 4K where the hardware allows. Each person watches the other two shares. Check small text and moving pictures in Standard, Plus and fullscreen.

For all six views, record sent and received resolution, frame rate, bitrate, lost packets and freezes. Reconnect one person, time the return of sound and picture, and try both mute controls. Record node CPU and RAM. [720p group test](benchmarks/README.md#three-concurrent-screen-shares) · [Source test](benchmarks/README.md#source-screen-sharing)

## After that

- **Mini in a real match.** Repeat one game scene with Respond closed, then in each mode. Record average FPS, 1% lows, CPU and RAM alongside the hardware, settings and call conditions.
- **Windows updates.** Work on publisher signing. Check restart, saved servers and nicknames, clean uninstall and recovery from an interrupted download.
- **Self-hosting.** On a fresh headless Ubuntu host, back up and restore a database. Check its integrity, identities, node version and recovery support. Measure CPU and RAM at idle and during a call.
- **Phones and Linux.** Try mic selection, camera and reconnects on Ubuntu, Android and iPhone. On real phones, check installation, screen locking, push-to-talk and voice activation.
- **Call reports.** Let testers preview and export timing and packet counts. Leave out addresses, nicknames, credentials, messages and audio.
- **Plus and server tools.** Turn poll results into decisions and follow-up tasks. Explore an optional read-only status view that server owners can revoke.

## Already checked

**12 December 2026.** Windows updated from 0.5.42 to 0.5.43, restarted, and recovered the same nickname and role after a clean install.

**11 December 2026 · Windows and recovery.** The 0.5.40 → 0.5.41 update exposed Source. The node upgrade kept all 17 database tables intact. The 0.5.41 → 0.5.42 update also passed. After uninstalling and clearing the test profile, the exported recovery file restored the account, which signed in again after restart. The shared server password alone was rejected. Separate tests covered channel history, an unreadable key and a lost sign-in response.

**11 December 2026 · Voice and windows.** The first idle microphone-to-headset test measured a median of 189.92 ms on a local node. Two local clients and a simulated route change tested call diagnostics as people joined and left. Desktop tests checked the backup reminder, cancelling and saving, restart, separate accounts and hiding the reminder in Mini. The Plus logo stayed centered at seven widths from 300 to 1320 px in development. The packaged Windows check is still open.
