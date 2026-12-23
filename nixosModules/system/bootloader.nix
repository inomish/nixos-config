{
  pkgs,
  flakeConfig,
  lib,
  ...
}:
{
  boot = {
    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot = {
        enable = true;
        editor = false;
        configurationLimit = 5;
      };
    };
    kernelParams = lib.mkIf flakeConfig.isLaptop [ "amdgpu.dcdebugmask=0x10" ];

    kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
  };
}
