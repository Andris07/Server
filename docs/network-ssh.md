# Network and SSH plan

**Current state:** SSH accepts keys only (root disabled) and only from private
networks. Ports 8080 and 8096 are open to every network the PC is connected to,
so use this only on a trusted home network.

## Add a device

1. On the **client** device create a key and set a passphrase:
   `ssh-keygen -t ed25519 -C "device-name"`
2. Add the content of its `.pub` file as one line to
   [`keys/authorized_keys`](../keys/authorized_keys). Never copy the private key.
3. On the server run `rebuild`, then commit and push the file.
4. Test from the client: `ssh andris@SERVER_IP` (`ip -4 addr` on the server).

Without any key in the file nobody can log in over SSH. Local login still works.
Add and test a key before the machine runs without a monitor.

To check that passwords are refused (expected: `Permission denied (publickey)`):

```bash
ssh -o PubkeyAuthentication=no andris@SERVER_IP
```

Set a DHCP reservation on the router, so `SERVER_IP` does not change.

## Next steps

1. **Remote:** Tailscale, without port forwarding (its addresses need their own
   firewall rule for SSH). Own WireGuard later.
2. **ATX + mini PC:** a mini PC with two network cards sits in front of the server.
   The home router stays.

```text
router -- LAN -- [mini PC: firewall] -- 10.10.10.0/24 -- server
```

A mini PC that is just another LAN device does not act as a firewall for the server.

## Public AI access (later)

```text
user -- HTTPS --> [mini PC: login, sessions, rate limit] -- private link --> [PC: Ollama]
```

Users only ever talk to the mini PC. It forwards prompts and returns answers.

- Open WebUI on the mini PC can provide the accounts; new users wait for approval.
- The PC accepts the Ollama port from the mini PC's address only. Ollama itself
  has no login.
- If every answer must be reviewed before it is sent, a small custom
  approval queue is needed.

## Rules
- SSH and the Ollama API are never public.
- The server's own firewall always stays enabled.
- A headless server needs remote LUKS unlock with a separate initrd host key:
  https://wiki.nixos.org/wiki/Remote_disk_unlocking
- Before any public access: authentication with MFA, rate limiting,
  monitoring and backups.
- An active Proton VPN connection can interfere with SSH on the LAN.
