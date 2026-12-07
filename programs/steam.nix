{
  inputs,
  pkgs,
  ...
}: {
  imports = [
    inputs.cachyos.nixosModules.cachyos-eac
    inputs.cachyos.nixosModules.epic-eac
  ];

  nixpkgs.overlays = [inputs.cachyos.overlays.pinned];

  cachyos-eac.enable = true;
  services.epic-eac.enable = true;

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  environment.systemPackages = with pkgs; [gale epic-games-launcher];
}
