# Password login is temporary: use it only on a trusted LAN.
# Key-only login comes next, see docs/network-ssh.md

{
  services.openssh =
  {
    enable = true;

    settings =
    {
      PermitRootLogin = "no";
      PasswordAuthentication = true;
    };
  };
}
