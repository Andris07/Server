# Weekly plan

| Week | Topic | Done when |
|---|---|---|
| 1 (until Dec 6) | Working base | Caelestia loads, Windows is in GRUB, Ollama runs on the GPU |
| 2 | SSH with keys, LAN only | key login works, password login is refused |
| 3 | Backups | a test restore succeeds |
| 4 | Remote access (Tailscale) | works over mobile data |
| 5 | AI tuning | model and context size fit 16 GB VRAM |
| 6 | Media HDD (no formatting, `nofail`) | Jellyfin plays; the PC also boots without the HDD |
| 7 | Secrets (sops-nix) and CI | `nix flake check` passes |
| 8 | Multi-host layout | separate `server` and `desktop` roles |
| 9+ | Move to the ATX server | it can be rebooted remotely |
| 10+ | Control node, gateway, own VPN | the server sits behind the mini PC |
| later | Public access, only if needed | MFA, monitoring and backups are in place |

Weekly routine: branch -> `nixos-rebuild test` -> `switch` -> push.
