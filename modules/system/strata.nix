# Data folder of Strata (not packaged here, installed by hand).
# Its models and engine live on the separate Btrfs subvolume /var/lib/strata
# (disko.nix). The link from the home folder is in home/andris/strata.nix

{
  # The subvolume is mounted as root, so the user needs ownership of it
  systemd.tmpfiles.rules = [ "d /var/lib/strata 0755 andris users - -" ];

  fileSystems."/home/andris/strata-models" =
  {
    device = "/var/lib/strata";
    fsType = "none";
    options = [ "bind" ];
    depends = [ "/var/lib/strata" ];
  };
}
