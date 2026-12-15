# Every installed app and package lives here.
# To add one: write its name into a list below, then rebuild.
# Search: https://search.nixos.org/packages?channel=unstable
#
# Not listed, because their own module installs and configures them:
#   Hyprland          modules/desktop/hyprland.nix
#   Caelestia + CLI   home/andris/caelestia.nix
#   Ly, PipeWire      modules/desktop/base.nix
#   Ollama            modules/services/ollama.nix
#   Open WebUI        modules/services/open-webui.nix
#   Jellyfin          modules/services/jellyfin.nix
#   OpenSSH           modules/services/openssh.nix

{ pkgs, inputs, ... }:

{
  environment.systemPackages = with pkgs;
  [
    # Development utilities
    git
    gh
    github-desktop
    vscode
    zed-editor

    # Browsers, Note-Taking, and Productivity utilities
    firefox
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    obsidian
    ytui-music
    mpv

    # AI and Media utilities
    (callPackage ./pkgs/open-webui-desktop.nix { })
    jellyfin-desktop
    claude-code

    (import ./pkgs/hermes-agent.nix
    {
      inherit inputs;
      system = pkgs.stdenv.hostPlatform.system;
    })

    # Desktop utilities
    alacritty
    fuzzel
    wl-clipboard
    cliphist

    # VPN and Networking utilities
    proton-vpn

    # System Monitoring and Hardware utilities
    btop-rocm
    nvtopPackages.amd

    # Linux utilities
    vim
    wget
    curl
    tree
    file
    unzip
    zip
    ripgrep
    fd
    jq

    # Hardware utilities
    pciutils
    usbutils
    lm_sensors
    smartmontools
    nvme-cli

    # Nix utilities
    nh
  ];

  fonts.packages = with pkgs;
  [
    noto-fonts
    nerd-fonts.jetbrains-mono
  ];
}
