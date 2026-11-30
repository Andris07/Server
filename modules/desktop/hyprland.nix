{ pkgs, ... }:

{
  programs.hyprland.enable = true;

  # File picker dialogs (browsers, VS Code, Obsidian)
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
}
