{ pkgs, lib, ... }:

{
  services.ollama =
  {
    enable = true;
    package = pkgs.ollama-rocm;
    host = "127.0.0.1";
    port = 11434;
    user = "ollama";

    environmentVariables =
    {
      OLLAMA_FLASH_ATTENTION = "1";
      OLLAMA_KV_CACHE_TYPE = "q8_0";
      OLLAMA_CONTEXT_LENGTH = "65536";
      OLLAMA_NUM_PARALLEL = "1";
    };

    # RX 9070 is gfx1201. Set rocmOverrideGfx only if ROCm does not detect it.
  };

  # /var/lib/ollama is a separate Btrfs mount point (disko.nix). With DynamicUser,
  # systemd would try to move it under /var/lib/private, which fails on a mount point.
  systemd.services.ollama.serviceConfig.DynamicUser = lib.mkForce false;

  # Not started at boot. Start and stop it with the aliases in home/andris/shell.nix
  systemd.services.ollama.wantedBy = lib.mkForce [ ];

  # The service sandbox lists this directory as writable,
  # so it has to exist before the service starts.
  systemd.tmpfiles.rules = [ "d /var/lib/ollama/models 0700 ollama ollama - -" ];
}
