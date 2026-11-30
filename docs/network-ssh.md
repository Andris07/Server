# Network and SSH plan

**Current state:** SSH with password (root disabled). Ports 22, 8080 and 8096
are open, so use this only on a trusted home network.

## Steps
1. **LAN:** DHCP reservation on the router; one ed25519 key per device
   (`ssh-keygen -t ed25519`); disable password login; allow SSH from the LAN only.
2. **Remote:** Tailscale, without port forwarding. Own WireGuard later.
3. **ATX + mini PC:** a mini PC with two network cards sits in front of the server.
   The home router stays.

```text
router -- LAN -- [mini PC: firewall] -- 10.10.10.0/24 -- server
```

A mini PC that is just another LAN device does not act as a firewall for the server.

## Rules
- SSH and the Ollama API are never public.
- The server's own firewall always stays enabled.
- A headless server needs remote LUKS unlock with a separate initrd host key:
  https://wiki.nixos.org/wiki/Remote_disk_unlocking
- Before any public access: authentication with MFA, rate limiting,
  monitoring and backups.
- An active Proton VPN connection can interfere with SSH on the LAN.
