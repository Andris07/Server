# Strata stores everything in ~/.local/share/strata. That path becomes a link to
# the separate subvolume mounted at /var/lib/strata, see modules/system/strata.nix
# If the real folder still exists, move its content away first (docs/strata.md).

{ config, ... }:

{
  home.file.".local/share/strata".source = config.lib.file.mkOutOfStoreSymlink "/var/lib/strata";
}
