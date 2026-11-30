# For an AMD CPU and AMD GPU. On different hardware, change this file
# and the Ollama package in modules/services/ollama.nix.

{
  hardware.cpu.amd.updateMicrocode = true;
  hardware.enableRedistributableFirmware = true;
  hardware.graphics.enable = true;

  boot.initrd.kernelModules = [ "amdgpu" ];
  boot.kernelModules = [ "kvm-amd" ];
}
