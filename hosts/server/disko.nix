# Disk layout. The target disk is NOT stored in the repository: it is read from
# hosts/server/disk-device, a one-line file with a /dev/disk/by-id/... path.
# Running disko ERASES that disk. See docs/installation.md

{ lib, ... }:

let
  deviceFile = ./disk-device;

  device =
    if builtins.pathExists deviceFile
    then lib.strings.trim (builtins.readFile deviceFile)
    else throw ''
      hosts/server/disk-device is missing.
      Create it (docs/installation.md) and build with a path: flake reference,
      for example: --flake path:.#server
    '';

  checkedDevice =
    if lib.hasPrefix "/dev/disk/by-id/" device
    then device
    else throw "hosts/server/disk-device must contain a /dev/disk/by-id/... path, got: ${device}";

in

{
  disko.devices = {
    disk.main = {
      type = "disk";
      device = checkedDevice;
      content = {
        type = "gpt";
        partitions = {
          ESP = {
            size = "1G";
            type = "EF00";
            content = {
              type = "filesystem";
              format = "vfat";
              mountpoint = "/boot";
              mountOptions = [ "umask=0077" ];
            };
          };
          luks = {
            size = "100%";
            content = {
              type = "luks";
              name = "cryptroot";
              settings.allowDiscards = true;
              content = {
                type = "btrfs";
                extraArgs = [ "-f" ];
                subvolumes = {
                  "/root" = {
                    mountpoint = "/";
                    mountOptions = [ "compress=zstd" "noatime" ];
                  };
                  "/home" = {
                    mountpoint = "/home";
                    mountOptions = [ "compress=zstd" "noatime" ];
                  };
                  "/nix" = {
                    mountpoint = "/nix";
                    mountOptions = [ "compress=zstd" "noatime" ];
                  };
                  "/log" = {
                    mountpoint = "/var/log";
                    mountOptions = [ "compress=zstd" "noatime" ];
                  };
                  "/ollama" = {
                    mountpoint = "/var/lib/ollama";
                    mountOptions = [ "compress=zstd" "noatime" ];
                  };
                  "/open-webui" = {
                    mountpoint = "/var/lib/open-webui";
                    mountOptions = [ "compress=zstd" "noatime" ];
                  };
                  "/jellyfin" = {
                    mountpoint = "/var/lib/jellyfin";
                    mountOptions = [ "compress=zstd" "noatime" ];
                  };
                  "/strata" = {
                    mountpoint = "/var/lib/strata";
                    mountOptions = [ "compress=zstd" "noatime" ];
                  };
                };
              };
            };
          };
        };
      };
    };
  };
}
