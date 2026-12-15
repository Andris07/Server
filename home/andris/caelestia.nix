# Caelestia shell and the `caelestia` CLI, installed by the upstream Home Manager
# module and started as a systemd user service with the graphical session.
#
# The code follows the newest upstream commit (flake.nix, no tag).
# Upstream's Nix package always labels itself "1.0.0", so only the label is
# replaced here with the newest release that the code contains.
# After a new upstream release, change `version`:
# https://github.com/caelestia-dots/shell/releases

{ inputs, lib, pkgs, ... }:

let
  version = "2.5.0";

  upstream = inputs.caelestia-shell.packages.${pkgs.stdenv.hostPlatform.system}.with-cli;

  relabelled = upstream.override
  {
    lib = lib //
    {
      cmakeFeature = name: value:
        lib.cmakeFeature name (if name == "VERSION" then version else value);
    };
  };

  shell = relabelled.overrideAttrs
  {
    inherit version;
    __intentionallyOverridingVersion = true;
  };

in

{
  imports = [ inputs.caelestia-shell.homeManagerModules.default ];

  programs.caelestia =
  {
    enable = true;
    package = shell;
    cli.enable = true;
    systemd.enable = false;
  };
}
