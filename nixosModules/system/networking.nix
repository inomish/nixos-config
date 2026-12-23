{
  flakeConfig,
  pkgs,
  ...
}:
{
  environment.systemPackages = [
    pkgs.gnome-network-displays
    pkgs.localsend
  ];

  systemd.services."NetworkManager-wait-online".enable = false;

  networking = {
    hostName = flakeConfig.networking.hostName;
    networkmanager.enable = true;
    nameservers = [
      "9.9.9.9"
      "1.1.1.1"
    ];
    firewall = {
      enable = true;
      allowedTCPPorts = [
        7236
        7250
        53317
      ];
      allowedUDPPorts = [
        7236
        5353
        53317
      ];
    };
  };
}
