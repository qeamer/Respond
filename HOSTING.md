# Host a Respond server on Ubuntu

From the download directory:

```sh
chmod +x respond-node-0.5.36-linux-amd64
./respond-node-0.5.36-linux-amd64 -addr 127.0.0.1:8080 -db ./respond.db
```

To appoint the first owner on a new, empty server, start it privately with `-first-owner` and a private setup password in `RESPOND_SERVER_PASSWORD`. Sign in with your own nickname first. Restart without the flag and change the server password before inviting others. Owners and admins can assign moderators from the connection indicator context menu. Moderators can move guests between channels.

Check `curl -fsS http://127.0.0.1:8080/api/v1/node/health`. For remote users, configure an HTTPS reverse proxy with WebSocket support, a persistent database, a reachable UDP port range for WebRTC media (set `RESPOND_UDP_PORT_RANGE` and allow it through the firewall), a stable secret in `RESPOND_TOKEN_SECRET` and a server password in `RESPOND_SERVER_PASSWORD`. Set `RESPOND_PUBLIC_IP` to the reachable public IP when hosting behind NAT. Use a dedicated service account for continuous hosting. Your server operator manages access and retention. The Helsinki test node is invitation-only.
