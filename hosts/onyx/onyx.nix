{
  inputs,
  self,
  ...
}: let
  flakeConfig = {
    flakePath = "/home/simon/Documents/nixos-config";
    stateVersion = "25.11";
    username = "simon";
    networking.hostName = "onyx";
    isLaptop = true;
  };
in {
  nixosConfigurations.onyx = {
    system = "x86_64-linux";
    specialArgs = {inherit inputs self flakeConfig;};
    modules = [
      ./hardware.nix

      ../../nixosModules/system/default.nix
      ../../nixosModules/docker.nix
      ../../nixosModules/development.nix
      ../../nixosModules/desktop/umbriel.nix
      ../../nixosModules/system/btrfs.nix

      ../../programs/mitos/module.nix
      ../../programs/chromium.nix
      ../../programs/kitty.nix
      ../../programs/nautilus.nix
      ../../programs/claude/module.nix
      ../../programs/git.nix
      ../../programs/fish.nix
      ../../programs/tailscale.nix
      ../../programs/tmux.nix
      ../../programs/gamedev.nix
      ../../programs/gpu-screen-recorder.nix
      {
        services.flatpak.enable = true;
      }
    ];
  };
}
