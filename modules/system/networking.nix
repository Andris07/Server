{
  networking.networkmanager.enable = true;

  # Ports are opened by the service modules (openFirewall)
  networking.firewall =
  {
    enable = true;

    # Needed by the Proton VPN WireGuard connection
    checkReversePath = "loose";
  };
}
