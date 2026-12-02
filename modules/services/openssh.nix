# Key-only SSH, reachable from private networks only.
# Add keys to keys/authorized_keys, see docs/network-ssh.md

let
  port = 22;

  # Private IPv4 ranges, plus IPv6 link-local and unique local addresses
  ipv4Ranges = [ "10.0.0.0/8" "172.16.0.0/12" "192.168.0.0/16" ];
  ipv6Ranges = [ "fe80::/10" "fc00::/7" ];

  allow = command: range:
    "${command} -A nixos-fw -p tcp -s ${range} --dport ${toString port} -j nixos-fw-accept\n";
in
{
  services.openssh =
  {
    enable = true;
    ports = [ port ];

    # The port is opened below, for private networks only
    openFirewall = false;

    settings =
    {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      AllowUsers = [ "andris" ];
    };
  };

  users.users.andris.openssh.authorizedKeys.keyFiles = [ ../../keys/authorized_keys ];

  networking.firewall.extraCommands =
    builtins.concatStringsSep ""
    (
      map (allow "iptables") ipv4Ranges
      ++ map (allow "ip6tables") ipv6Ranges
    );
}
