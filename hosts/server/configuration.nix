{ ... }:

let
  # Generated on each machine, never committed (docs/installation.md)
  hardwareFile = ./hardware-configuration.nix;

  hardwareConfiguration =
    if builtins.pathExists hardwareFile
    then hardwareFile
    else throw ''
      hosts/server/hardware-configuration.nix is missing.
      Generate it (docs/installation.md) and build with a path: flake reference,
      for example: --flake path:.#server
    '';

in

{
  imports =
  [
    ./disko.nix
    hardwareConfiguration

    ../../packages.nix

    ../../modules/boot/grub.nix

    ../../modules/desktop/base.nix
    ../../modules/desktop/hyprland.nix
    ../../modules/desktop/keyring.nix

    ../../modules/hardware/amd.nix

    ../../modules/services/jellyfin.nix
    ../../modules/services/ollama.nix
    ../../modules/services/open-webui.nix
    ../../modules/services/openssh.nix

    ../../modules/system/home-manager.nix
    ../../modules/system/locale.nix
    ../../modules/system/networking.nix
    ../../modules/system/nix.nix
    ../../modules/system/service-control.nix
    ../../modules/system/strata.nix
    ../../modules/system/users.nix
    ../../modules/system/zram.nix
  ];

  networking.hostName = "server";

  programs.nix-ld.enable = true;

  # Release of the first installation. Do not change it on upgrades.
  system.stateVersion = "26.05";
}
