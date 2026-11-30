{
  services.jellyfin =
  {
    enable = true;
    openFirewall = true;
  };

  # This repository never formats the media HDD. Mounting it: docs/weekly-plan.md
  systemd.tmpfiles.rules = [ "d /srv/media 0755 jellyfin jellyfin - -" ];
}
