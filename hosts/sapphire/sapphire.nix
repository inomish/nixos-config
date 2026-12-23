{
  inputs,
  self,
  ...
}:
let
  flakeConfig = {
    flakePath = "/home/simon/Documents/nixos-config";
    stateVersion = "25.11";
    username = "simon";
    networking.hostName = "sapphire";
    isLaptop = false;
  };
  wlib = inputs.wrapper-modules.lib;
in
{
  nixosConfigurations.sapphire = {
    system = "x86_64-linux";
    specialArgs = {
      inherit
        inputs
        self
        flakeConfig
        wlib
        ;
    };
    modules = [
      ./hardware.nix

      ../../nixosModules/system/default.nix
      ../../nixosModules/docker.nix
      ../../nixosModules/development.nix
      ../../nixosModules/system/btrfs.nix
      ../../nixosModules/desktop/umbriel.nix

      ../../programs/chromium.nix
      ../../programs/steam.nix
      ../../programs/kitty.nix
      ../../programs/mitos/module.nix
      ../../programs/minecraft.nix
      ../../programs/git.nix
      ../../programs/claude/module.nix
      ../../programs/roblox.nix
      ../../programs/luciole.nix
      ../../programs/fish.nix
      ../../programs/gamedev.nix
      ../../programs/tealdeer.nix
      ../../programs/teams.nix
      ../../programs/tailscale.nix
    ];
  };
}
