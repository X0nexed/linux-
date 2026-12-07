{ pkgs, ... }:

{
  # AMD GPU support for modern AMD GPUs with the amdgpu kernel driver.
  boot.initrd.kernelModules = [ "amdgpu" ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;

    extraPackages = with pkgs; [
      amdvlk
      rocmPackages.clr.icd
    ];

    extraPackages32 = with pkgs; [
      pkgsi686Linux.amdvlk
    ];
  };

  hardware.amdgpu = {
    initrd.enable = true;
  };
}
