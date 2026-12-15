{ lib, ... }:

{
  services.open-webui =
  {
    enable = true;
    host = "0.0.0.0";
    port = 8080;
    openFirewall = true;

    environment =
    {
      OLLAMA_BASE_URL = "http://127.0.0.1:11434";
      SCARF_NO_ANALYTICS = "True";
      DO_NOT_TRACK = "True";
      ANONYMIZED_TELEMETRY = "False";
    };
  };

  # Not started at boot. Start and stop it with the aliases in home/andris/shell.nix
  systemd.services.open-webui.wantedBy = lib.mkForce [ ];

  # Static user for the same reason as Ollama (separate mount point)
  users.users.open-webui =
  {
    isSystemUser = true;
    group = "open-webui";
  };

  users.groups.open-webui = { };

  systemd.services.open-webui.serviceConfig =
  {
    DynamicUser = lib.mkForce false;
    User = "open-webui";
    Group = "open-webui";

    # Hardening that DynamicUser used to provide implicitly
    NoNewPrivileges = true;
    ProtectSystem = "strict";
    RemoveIPC = true;
    RestrictSUIDSGID = true;
  };
}
