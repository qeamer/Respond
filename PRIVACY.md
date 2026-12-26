# Respond+ privacy

Downloading Respond and joining a voice server are separate steps. GitHub serves these release files and supplies aggregate download counts for each file. Multiple downloads by one person count separately. GitHub describes its own data handling in the [GitHub Privacy Statement](https://docs.github.com/en/site-policy/privacy-policies/github-general-privacy-statement).

When you join a server, its operator receives your nickname, connection information and the content you choose to share. The operator controls access, logging, retention and any enabled recording. Ask your host for their privacy notice. The client offers microphone, camera and screen sharing. Its Ro+ microphone filter runs locally. WebRTC connection setup may contact a configured STUN service, which can receive your IP address.

External image URLs in earlier versions can load automatically. The image host can receive your IP address and the requested URL. Respond 0.5.97 makes external images opt-in per image; uploaded images and node-hosted images remain available. Desktop updates contact GitHub. If an independent operator configures TURN or external authentication, that service can receive connection or authentication metadata.

For automatic AFK, the Windows app checks how long the session has been idle. The check stays on your PC. The server receives your away status and channel change.

On a shared PC, leave **Remember me on this PC** unchecked. Keep your personal recovery code private. Independent server operators may opt in to reporting aggregate concurrent-session counts.

## Screen sharing and recovery

When you open a screen share, the node associates the subscription with your account. Supported versions show your nickname to the person sharing and play a short sound when you start watching. Closing a share ends viewing. The viewer list cannot detect screen captures or people watching another person's display.

**In development** · Clients with adaptive viewing send a requested resolution tier to the node. It sends the set of requested tiers to the sharing client and a source tier to viewers. The sender may infer a single viewer’s choice. Exact monitor dimensions, display scaling and pan coordinates stay on the device for this feature.

A permitted administrator can issue a single-use recovery code after checking your identity. It expires after 15 minutes. Your original key remains valid. Treat a lost or exposed key separately and contact the server operator. Keep all codes private.

## Devices and local storage

| Platform | What to check |
| --- | --- |
| Windows | The desktop app can access the microphone, camera and a selected capture source. Sharing the entire display can reveal notifications and other windows. Remembered sign-in can keep a Windows-protected copy of the credential. Check saved logins before lending a PC to someone else. |
| Ubuntu, Linux and Arch | Desktop launchers open a local browser interface. The browser controls microphone and camera permissions and can keep site data. The local node also has its own data directory. Clearing the browser alone does not clear that directory. |
| Android | The 0.7.6 launcher opens an HTTPS address in a browser and saves the address you entered, including any invitation path or parameters. Use a plain server address. To remove it, clear launcher storage and check browser history separately. A change to remember only the origin is in development. |
| iPhone and iPad | Respond opens as a website or Home Screen web app. Review site permissions and stored data on the device. A browser or web app can remember sign-in information separately from other devices. |

**Before clearing data**, save your recovery code privately. Clearing local data can remove your only local sign-in credential. Ask the node operator about deleting server records. For the Helsinki test node, use the contact below.

## Diagnostics in earlier versions

Earlier clients, including the original 0.5.96 release, enabled central diagnostics by default. They can attempt to send Supabase a nickname, app version, Ro+ setting, event type, call duration, interruption count and optional error notes. These reports can identify a user. On older clients you can disable **Send testlogg** in Settings. Contact the operator about earlier reports. The Helsinki web app has removed this diagnostic sender. An earlier version of this notice said the central testlogg table was absent. That was wrong: it still accepted reports until 22 December 2026. Writing is now blocked, so legacy attempts can no longer store reports there. Older installed clients may still attempt requests. Use the latest available release. The diagnostic sender was removed in 0.5.97. Until you update, disable diagnostics in settings.

## Helsinki server-node

Kent Nygjerdet operates the invitation-only test server-node. Its notices explain how it processes data, how long it keeps records and how to request access or deletion. For another server, contact its operator. [English notice](https://respond.5-222-37-123.sslip.io/assets/privacy-en.html) · [Norwegian notice](https://respond.5-222-37-123.sslip.io/assets/privacy-no.html)

For product questions or privacy requests about the test server-node, contact the operator by email. Include your server and nickname when relevant. Keep passwords and recovery codes private. [qeamer@gmail.com](mailto:qeamer@gmail.com)
