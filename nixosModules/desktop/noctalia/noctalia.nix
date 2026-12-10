{
  inputs,
  lib,
  pkgs,
  ...
}: {
  programs.noctalia = {
    enable = true;
    package = inputs.wrapper-modules.wrappers.noctalia.wrap {
      inherit pkgs;
      settings = lib.importTOML ./settings.toml;
    };
    recommendedServices.enable = true;
    systemd.enable = true;
  };
  environment.systemPackages = with pkgs; [
    gpu-screen-recorder
    gnome-network-displays
  ];

  networking.networkmanager.enable = true;

  networking.firewall = {
    allowedTCPPorts = [7236 7250 53317];
    allowedUDPPorts = [7236 5353 53317];
  };

  environment.etc."wallpaper.png" = {
    source = ./blue.png;
  };
}
