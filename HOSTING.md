# Respond on Linux

## Join a server on Ubuntu or Arch

Download the package for your desktop from [Downloads](README.md#downloads). Run the matching command in your download folder, then open Respond from the applications menu. Your browser will ask for microphone access.

**Ubuntu x64**

```sh
sudo apt install ./respond-test_0.7.15-1_amd64.deb
```

**Arch x64**

```sh
sudo pacman -U ./respond-0.7.15-1-x86_64.pkg.tar.gz
```

## Set up a private node on Linux x64

Download the standalone node and run these commands from your download folder.

```sh
chmod +x respond-node-0.7.15-linux-amd64
./respond-node-0.7.15-linux-amd64 -install
```

Follow the terminal instructions to create the owner account. This setup listens on loopback and stores its files under `~/.local/share/respond-node/`. To update this installation, back up the folder, run the new binary with `-install` and restart the node. The installer replaces the program and keeps the database and passwords.

### Upgrading from 0.7.5–0.7.8

1. Arrange a short break in calls. Stop the node and back up the installed directory, including the database, settings and any separate data paths.
2. Use the [0.7.15 Linux binary](https://github.com/qeamer/Respond/releases/tag/v0.7.15) and the install command above under the existing service account for a standard installation. Keep the existing public address, ports and credentials.
3. Restart using your existing launcher. Check the running version with `/version` and ask a second client to open a share. The sender should see the viewer’s name and hear one chime.

Version 0.7.15 gives browsers and phones the new look and has no other server changes. Version 0.7.14 adds the Info channel and the new look in browsers. It adds an Info room to your existing database when it starts, so back up first. Version 0.7.13 updates the picture view and upload sound in browsers. Version 0.7.12 lets browsers and phones hear share sound in stereo, and 0.7.11 updated their web interface. Version 0.7.10 has no server changes, and 0.7.9 reuses video buffers. Versions 0.7.7 to 0.7.13 share the same server protocol and database.

On 0.7.7 or later, type `/config` in the node console to find the active file. Manual startup creates a missing `server.conf` beside the database by default. Keep using the same database and explicit configuration path if you already have one. Existing settings are preserved.

### Admin commands

| Where | Command | Purpose |
| --- | --- | --- |
| Running node | `/help` or `/guide` | Show command names or worked examples. |
| Running node | `/members` | Review roles before granting access. |
| Running node | `/check` → `/update` | Check first, then prepare a supported Linux update. |
| Separate SSH session | `./start recover "NAME"` | Start private recovery for one verified member. |
| Installed folder | `./start config` | Edit server settings. |

**Lost nickname key?** Use member recovery. A configuration reset changes server settings and is unnecessary for this.

Open [commandolines.txt](https://github.com/qeamer/Respond/releases/download/v0.7.15/commandolines.txt) or run `./start guide` in the installed folder. Use `./start config` to edit server.conf. In the running server console, use `/members` to check roles and `/recover NAME` to issue a one-time code after verifying identity. Confirm within 60 seconds with `/confirm`. Share the code privately. It expires after 15 minutes and grants access with the same role. The original key stays valid.

From 0.7.6, use `/check` to check the version and `/update` to prepare an installed Linux node update. Review active calls before confirming the restart. Use `/cancel` to wait.

## Host a dedicated server

Use the standalone Linux x64 binary. For a local check, run these commands in the folder where you want to keep the database. To claim the first owner account, follow the setup steps below before anyone signs in.

```sh
chmod +x respond-node-0.7.15-linux-amd64
./respond-node-0.7.15-linux-amd64 -addr 127.0.0.1:8080 -db ./respond.db
```

On a new, empty server, press Ctrl+C to stop the local check. Set a private setup password in `RESPOND_SERVER_PASSWORD` and repeat the last command with `-first-owner` appended. Sign in at `http://127.0.0.1:8080` with your own nickname first. Restart without the flag and change the server password before inviting others. The shield beside **Channels** opens the list of people and rooms. The owner picks admins, and owners and admins pick moderators. Moderators can move guests between channels and pause them for 10 minutes.

To make an existing account the owner, stop the server and run this as the user that owns the database:

```sh
./respond-node-0.7.15-linux-amd64 -db ./respond.db -owner "Name"
```

Check `curl -fsS http://127.0.0.1:8080/api/v1/node/health`. For remote users, configure an HTTPS reverse proxy with WebSocket support, a persistent database, a reachable UDP port range for WebRTC media (set `RESPOND_UDP_PORT_RANGE` and allow it through the firewall), a stable secret in `RESPOND_TOKEN_SECRET` and a server password in `RESPOND_SERVER_PASSWORD`. Set `RESPOND_PUBLIC_IP` to the reachable public IP when hosting behind NAT. Use a dedicated service account for continuous hosting. Your server operator manages access and retention. The test server-node is invitation-only.
