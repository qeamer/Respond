<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/modes-intro.png">
  <img src="assets/modes-intro-light.png" alt="Respond+. Zero bloat, Pure voice. Low-latency VoIP for business and gaming. Mini, Standard and Plus." width="100%">
</picture>

Talk through the next round, share your screen, or bring the team into a video meeting. Respond+ connects to the server you choose. Its **Ro+ noise engine** processes your microphone locally before Opus encodes your voice.

**[Download Respond 0.5](#downloads)**　·　[Changelog](CHANGELOG.md)　·　[Roadmap](ROADMAP.md)

### *Mini · Standard · Plus*

| Mini | Standard | Plus |
| --- | --- | --- |
| A slim voice bar alongside your game. | Voice channels, chat and shared files. | Video meetings, screen sharing and channel polls. |

<details><summary>See the three windows in #Game.1</summary>

**Mini**<br><img src="assets/mini.png" width="400" alt="Mini voice strip in Game.1">

**Standard**<br><img src="assets/standard.png" width="300" alt="Compact voice channel tree and team chat">

**Plus**<br><img src="assets/plus.png" width="840" alt="Channel chat beside a team poll with four votes">

</details>

<img src="assets/focused-voice.png" width="240" alt="Ro+ · Focused Voice">

### *A small footprint*

**147 MB RAM** at the sign-in screen in our Windows test of the release build. The highest sample was **147.0 MB**, including WebView2.

In a separate paired test on this PC, the Windows release candidate averaged **147.4 MB** and TeamSpeak 6 averaged **353.9 MB**. That is **58% less RAM at disconnected startup**. Both clients used fresh profiles, with voice and video off. Game FPS, call latency and noise reduction have separate tests. [Method, samples and limitations](benchmarks/README.md)

### *Microphone and playback*

Hold **+** and press **M** to mute your mic. Tap **+** to raise playback by five points, or hold **+** and press **−** to lower it. While typing in chat, these keys enter text. Windows game controls are available in **Settings → General → Keyboard shortcuts**.

## Downloads

<p>
<a href="https://github.com/qeamer/Respond/releases/download/v0.5.0/Respond-Setup-0.5.0.exe"><img src="assets/windows.svg" width="320" alt="Download Windows x64 installer"></a>
<a href="https://github.com/qeamer/Respond/releases/download/v0.5.0/respond-test_0.5.0-1_amd64.deb"><img src="assets/ubuntu.svg" width="320" alt="Download Ubuntu amd64 browser client"></a><br>
<a href="https://github.com/qeamer/Respond/releases/download/v0.5.0/respond-node-0.5.0-linux-amd64"><img src="assets/server.svg" width="320" alt="Download dedicated Linux amd64 server"></a>
<a href="https://github.com/qeamer/Respond/releases/download/v0.5.0/Respond-Android-0.5.0.apk"><img src="assets/android.svg" width="320" alt="Download Android preview launcher"></a>
</p>

[Verify the downloads · SHA-256](https://github.com/qeamer/Respond/releases/download/v0.5.0/SHA256SUMS.txt)　·　[Release notes](https://github.com/qeamer/Respond/releases/tag/v0.5.0) · [Third-party notices](https://github.com/qeamer/Respond/releases/download/v0.5.0/Third-party-notices.txt)

**Join a call.** Choose **Join server**, enter the address from your host, choose a nickname and save your recovery code. The Windows installer is currently unsigned and Windows may display an unknown-publisher warning. Ubuntu opens the client in your browser. The Android preview opens your host’s HTTPS address in a browser. Voice and video on physical mobile devices are still being tested.

<details><summary>Run a dedicated server on Ubuntu</summary>

From the download directory:

```sh
chmod +x respond-node-0.5.0-linux-amd64
./respond-node-0.5.0-linux-amd64 -addr 127.0.0.1:8080 -db ./respond.db
```

Check `curl -fsS http://127.0.0.1:8080/api/v1/node/health`. For remote users, configure an HTTPS reverse proxy with WebSocket support, a persistent database, a reachable UDP port range for WebRTC media (set `RESPOND_UDP_PORT_RANGE` and allow it through the firewall), a stable secret in `RESPOND_TOKEN_SECRET` and a server password in `RESPOND_SERVER_PASSWORD`. Set `RESPOND_PUBLIC_IP` to the reachable public IP when hosting behind NAT. Use a dedicated service account for continuous hosting. Your server operator manages access and retention. The Helsinki test node is invitation-only.

</details>

[Privacy and server operators](PRIVACY.md) · **Support** · Kent Nygjerdet · [qeamer@gmail.com](mailto:qeamer@gmail.com)
