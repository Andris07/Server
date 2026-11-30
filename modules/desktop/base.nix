{
  services.displayManager.ly.enable = true;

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
