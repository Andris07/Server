{
  boot.loader =
  {
    grub =
    {
      enable = true;
      device = "nodev";
      efiSupport = true;

      # Detects Windows on the other SSD and adds it to the boot menu
      useOSProber = true;

      configurationLimit = 10;
    };

    efi.canTouchEfiVariables = true;
  };
}
