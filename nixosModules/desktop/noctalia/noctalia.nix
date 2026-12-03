{
  flakeConfig,
  pkgs,
  ...
}: {
  programs.noctalia = {
    enable = true;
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

  hjem = {
    clobberByDefault = true;
    users."${flakeConfig.username}" = {
      user = "${flakeConfig.username}";
      directory = "/home/${flakeConfig.username}";
      files = {
        ".local/state/noctalia/settings.toml" = {
          source = ./settings.toml;
          type = "copy";
          permissions = "0644";
        };
      };
    };
  };
  environment.etc."wallpaper.png" = {
    source = ./blue.png;
  };
}
