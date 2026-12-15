{ pkgs, ... }:

{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  nix.gc =
  {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  systemd.services.nixos-generation-retention =
  {
    description = "Keep only the latest 15 NixOS generations";

    wantedBy = [ "nix-gc.service" ];
    before = [ "nix-gc.service" ];

    serviceConfig.Type = "oneshot";

    script =
    ''
      ${pkgs.nix}/bin/nix-env \
        --delete-generations +15 \
        --profile /nix/var/nix/profiles/system
    '';
  };

  nix.optimise.automatic = true;

  nixpkgs.config.allowUnfree = true;
}
