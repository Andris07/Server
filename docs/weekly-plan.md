# Weekly plan

| Week | Topic | Done when |
|---|---|---|
| 1 | Working base | Caelestia loads, Windows is in GRUB, Ollama runs on the GPU |
| 2 | SSH with keys, LAN only | key login works, password login is refused |
| 3 | On-demand services, lean startup | Ollama, Open WebUI and Jellyfin start only on a command; low RAM after boot |
| 4 | Agents (Claude Code, Hermes) with Strata | an agent session runs on the local model and is visible in Open WebUI |
| 5 | Backups | a test restore succeeds |
| 6 | Remote access (Tailscale) | works over mobile data |
| 7 | AI tuning | model, context and the desktop fit 16 GB VRAM together |
| 8 | Media HDD (no formatting, `nofail`) | Jellyfin plays; the PC also boots without the HDD |
| 9 | Secrets (sops-nix) and CI | `nix flake check` passes |
| 10 | Multi-host layout | separate `server` and `desktop` roles |
| 11+ | Move to the ATX server | it can be rebooted remotely |
| 12+ | Control node, gateway, own VPN | the server sits behind the mini PC |
| later | Public access, only if needed | MFA, monitoring and backups are in place |

Weekly routine: branch -> `nixos-rebuild test` -> `switch` -> push.
