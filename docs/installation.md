# Installation

Three files exist only on the machine and are never pushed:

| File | Created by |
|---|---|
| `hosts/server/disk-device` | you (one line, only needed for formatting) |
| `hosts/server/hardware-configuration.nix` | `nixos-generate-config` |
| `flake.lock` | Nix, on the first build |

Always use a `path:` flake reference. With a plain `.` Nix reads the Git
repository and does not see the ignored files.

## New machine

> **This erases the selected disk.** Do not run these steps on an installed system.

Requirements: UEFI, internet, AMD hardware (otherwise adjust
`modules/hardware/amd.nix` and the Ollama package).

Boot the NixOS installer USB. Run the first block, wait for the new shell,
then run the second one.

```bash
sudo -i
export NIX_CONFIG="experimental-features = nix-command flakes"
nix-shell -p git
```

```bash
git clone https://github.com/Andris07/Server /tmp/server_repo
cd /tmp/server_repo
```

**1. Choose the disk.** Check model, size and serial. Use the whole disk,
not an entry ending in `-part1`.

```bash
lsblk -d -o NAME,SIZE,MODEL,SERIAL
ls -l /dev/disk/by-id/
echo "/dev/disk/by-id/YOUR_DISK_ID" > hosts/server/disk-device
lsblk -o NAME,SIZE,MODEL,FSTYPE "$(readlink -f "$(cat hosts/server/disk-device)")"
```

**2. Generate the hardware configuration.**

```bash
nixos-generate-config --show-hardware-config --no-filesystems \
  > hosts/server/hardware-configuration.nix
```

**3. Create the volumes.** The script lists the disk it is about to erase and
continues only if you type `yes`. Check that line. Then set the disk
encryption password (asked twice).

```bash
nix build "path:$PWD#nixosConfigurations.server.config.system.build.destroyFormatMount" \
  -o /tmp/format-disk
/tmp/format-disk/bin/disko-destroy-format-mount
findmnt -R /mnt
```

**4. Install.** Copy the repository first, so the machine keeps its local files.
The installer asks for a root password at the end.

```bash
mkdir -p /mnt/home/andris
cp -a /tmp/server_repo /mnt/home/andris/server_repo
nixos-install --flake "path:/mnt/home/andris/server_repo#server"
nixos-enter --root /mnt -c 'passwd andris'
nixos-enter --root /mnt -c 'chown -R andris:users /home/andris'
reboot
```

After login, `rebuild` works.

## Already installed machine

No formatting, so `disk-device` is not needed. Clone into `~/server_repo`,
generate the hardware configuration and build.

This only works if the machine was installed with this disk layout. Check that
the system disk has the partition labels `disk-main-ESP` and `disk-main-luks`:

```bash
lsblk -o NAME,SIZE,FSTYPE,PARTLABEL,MOUNTPOINTS
```

```bash
cd ~/server_repo
sudo nixos-generate-config --show-hardware-config --no-filesystems \
  > hosts/server/hardware-configuration.nix
nixos-rebuild build --flake path:.#server
sudo nixos-rebuild switch --flake path:.#server
```

**Never run the formatting step here.**

## Versions

Without a committed `flake.lock`, each new machine gets the newest versions
available on the day of its first build. An upstream change can therefore break
a fresh build. An existing machine keeps its local `flake.lock` until you run
`update`. If an update breaks something, pick the previous entry in the GRUB menu.
