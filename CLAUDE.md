# Working notes

## Context
- Dual-boot main PC: AMD CPU, RX 9070, 32 GB RAM. NixOS on the 1 TB KC3000.
- Never touch the Windows SSD (2 TB) or the HDD (4 TB).
- Goal: later a dedicated ATX server with a mini PC as control node.

## Rules
- This is a base repository. `flake.lock`, `hosts/server/disk-device` and
  `hosts/server/hardware-configuration.nix` are local: never commit or ship them.
- Build only with `path:` references, a Git flake does not see ignored files.
- Minimal setup; extras only on request. Ask before removing a feature.
- All code comments and documentation are in English. Chat is in Hungarian.
- Apps go into `packages.nix`.
- Style: opening `{` and `[` of multi-line blocks go on their own line;
  blank lines between logical blocks. One-line sets and lists stay inline.
  Do not run nixfmt or other formatters, they undo this style.
- Keybindings: follow github.com/Andris07/nixos_flake_config
  (`home/andris/hyprland.nix`), plus the Caelestia binds.
- Caelestia: follow upstream HEAD, never pin an old tag (an old CLI recipe broke
  the build). Only the version label is overridden.
- No secrets in the repository (SSH public keys are fine). Deliver only the
  changed files unless a full zip is requested.
- Do not claim a fix works before it was built or confirmed on the machine.

## Status
- Installed from the base repository (week 1).
- Week 2: key-only SSH from private networks. To verify: key login from a client.
- Windows is listed in GRUB. Ollama, Open WebUI, Jellyfin were reachable.
- Not yet confirmed: Caelestia version and startup, keybindings, Ollama on GPU.
