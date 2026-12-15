{ lib, ... }:

{
  services.jellyfin =
  {
    enable = true;
    openFirewall = true;
  };

  # Not started at boot. Start and stop it with the aliases in home/andris/shell.nix
  systemd.services.jellyfin.wantedBy = lib.mkForce [ ];

  # This repository never formats the media HDD. Mounting it: docs/weekly-plan.md
  systemd.tmpfiles.rules = [ "d /srv/media 0755 jellyfin jellyfin - -" ];
}
