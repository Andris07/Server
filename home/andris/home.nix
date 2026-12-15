{ inputs, ... }:

{
  imports =
  [
    inputs.hermes-agent.homeManagerModules.default
    ./caelestia.nix
    ./git.nix
    ./hyprland.nix
    ./shell.nix
    ./strata.nix
  ];

  programs.hermes-agent.enable = true;

  home.username = "andris";
  home.homeDirectory = "/home/andris";
  
  home.sessionPath =
  [
    "home/andris/.local/bin"
  ];
  
  home.stateVersion = "26.05";
}
