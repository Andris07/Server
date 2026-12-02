# NixOS server

Base repository: clone it on a machine, create the local files, and use it.
New here? Start with the [installation guide](docs/installation.md).

| To modify | File |
|---|---|
| Apps and packages | [`packages.nix`](packages.nix) |
| Flake inputs | [`flake.nix`](flake.nix) |
| Imported modules, hostname | [`configuration.nix`](hosts/server/configuration.nix) |
| Disk layout | [`disko.nix`](hosts/server/disko.nix) |
| Target disk (local, not pushed) | `hosts/server/disk-device` |
| Detected hardware (local, not pushed) | `hosts/server/hardware-configuration.nix` |
| AMD CPU and GPU | [`amd.nix`](modules/hardware/amd.nix) |
| Boot menu | [`grub.nix`](modules/boot/grub.nix) |
| Keybindings, keyboard layout | [`hyprland.nix`](home/andris/hyprland.nix) |
| Caelestia shell | [`caelestia.nix`](home/andris/caelestia.nix) |
| Login screen, audio | [`base.nix`](modules/desktop/base.nix) |
| Git name and email | [`git.nix`](home/andris/git.nix) |
| Shell aliases and prompt | [`shell.nix`](home/andris/shell.nix) |
| User and groups | [`users.nix`](modules/system/users.nix) |
| Language, time zone | [`locale.nix`](modules/system/locale.nix) |
| Network, firewall | [`networking.nix`](modules/system/networking.nix) |
| Nix settings, cleanup | [`nix.nix`](modules/system/nix.nix) |
| Ollama | [`ollama.nix`](modules/services/ollama.nix) |
| Open WebUI | [`open-webui.nix`](modules/services/open-webui.nix) |
| Jellyfin | [`jellyfin.nix`](modules/services/jellyfin.nix) |
| SSH settings | [`openssh.nix`](modules/services/openssh.nix) |
| SSH public keys | [`authorized_keys`](keys/authorized_keys) |

## Rebuild

```bash
sudo nixos-rebuild switch --flake path:.#server   # in the repository folder
rebuild                                           # anywhere (repo: ~/server_repo)
update                                            # newer versions, then run rebuild
```

Use `path:`. A plain `--flake .` does not see the local files.

## Keybindings

| Keys | Action |
|---|---|
| `Super+Enter` / `Super+D` / `Super+W` | Terminal / Fuzzel / Firefox |
| `Super+Space` / `Super+L` / `Super+Esc` | Caelestia launcher / lock / session menu |
| `Super+Q` or `Alt+F4` | Close window |
| `Super+F` / `Super+Shift+Space` | Fullscreen / floating |
| `Super+Arrows` | Move focus |
| `Super+1..9` / `Super+Shift+1..9` | Switch workspace / move window |
| `Super+Shift+V` | Clipboard history |
| `Super+Shift+E` | Exit Hyprland |

## Services

| Service | Address |
|---|---|
| Open WebUI | `http://localhost:8080` |
| Jellyfin | `http://localhost:8096` |
| Ollama API | `http://127.0.0.1:11434` |

> **Caution:** the disko step **erases** the disk named in `hosts/server/disk-device`.

## Docs

- [Installation](docs/installation.md)
- [Weekly plan](docs/weekly-plan.md)
- [Network and SSH](docs/network-ssh.md)
