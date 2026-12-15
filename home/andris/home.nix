{ inputs, ... }:

{
  imports =
  [
    ./caelestia.nix
    ./git.nix
    ./hyprland.nix
    ./shell.nix
    ./strata.nix
  ];

  home.username = "andris";
  home.homeDirectory = "/home/andris";
  
  home.sessionPath =
  [
    "home/andris/.local/bin"
  ];
  
  home.stateVersion = "26.05";
}
