{
  inputs,
  pkgs,
  ...
}:
{
  imports = [ inputs.cachyos.nixosModules.cachyos-eac ];
  nixpkgs.overlays = [ inputs.cachyos.overlays.pinned ];

  cachyos-eac = {
    enable = true;
    enableBootloader = true;
  };

  specialisation.eac.configuration = {
    imports = [
      inputs.cachyos.nixosModules.epic-eac
    ];

    services.epic-eac.enable = true;

    environment.systemPackages = [
      pkgs.epic-games-launcher
    ];
  };

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  environment.systemPackages = with pkgs; [
    gale
    heroic
  ];
}
