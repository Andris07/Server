{ pkgs, ... }:

{
  services.displayManager.ly.enable = true;

  services.displayManager.sessionPackages =
  [
    (pkgs.runCommand "hyprland-caelestia-session"
      {
        passthru.providedSessions = [ "hyprland-caelestia" ];
      }
      ''
        mkdir -p $out/share/wayland-sessions

        cat > $out/share/wayland-sessions/hyprland-caelestia.desktop <<EOF
        [Desktop Entry]
        Name=Hyprland (Caelestia Shell)
        Comment=Hyprland with Caelestia Shell
        Exec=${pkgs.coreutils}/bin/env CAELESTIA_SHELL=1 Hyprland
        Type=Application
        DesktopNames=Hyprland
        EOF
      ''
    )
  ];

  services.pipewire =
  {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  security.rtkit.enable = true;

  environment.sessionVariables =
  {
    NIXOS_OZONE_WL = "1";
    XKB_DEFAULT_LAYOUT = "hu";
  };
}
