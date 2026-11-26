{pkgs, ...}: {
  boot = {
    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot = {
        enable = true;
        editor = false;
        configurationLimit = 5;
      };
    };
    kernelParams = ["amdgpu.dcdebugmask=0x10"];
    kernelPackages = pkgs.linuxPackages_latest;
  };
}
