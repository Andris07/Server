{ pkgs, lib, ... }:

{
  services.ollama =
  {
    enable = true;
    package = pkgs.ollama-rocm;
    host = "127.0.0.1";
    port = 11434;
    user = "ollama";

    # RX 9070 is gfx1201. Set rocmOverrideGfx only if ROCm does not detect it.
  };

  environmentVariables =
  {
    OLLAMA_FLASH_ATTENTION = "1";
    OLLAMA_KV_CACHE_TYPE = "q8_0";
    OLLAMA_CONTEXT_LENGTH = "65536";
  };

  # /var/lib/ollama is a separate Btrfs mount point (disko.nix). With DynamicUser,
  # systemd would try to move it under /var/lib/private, which fails on a mount point.
  systemd.services.ollama.serviceConfig.DynamicUser = lib.mkForce false;

  # The service sandbox lists this directory as writable,
  # so it has to exist before the service starts.
  systemd.tmpfiles.rules = [ "d /var/lib/ollama/models 0700 ollama ollama - -" ];
}
