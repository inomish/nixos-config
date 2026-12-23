{
  outputs =
    { self, ... }:
    let
      inputs = import ./.tack // {
        inherit self;
      };
      defaultModules = with inputs; [
        hjem.nixosModules.default
        ({ pkgs, ... }: {
          environment.systemPackages = [ pkgs.tack ];
        })
      ];
      mkHost =
        path:
        let
          hostConfigs = (import path { inherit inputs self; }).nixosConfigurations;
        in
        builtins.mapAttrs (
          name: cfg:
          inputs.nixpkgs.lib.nixosSystem {
            inherit (cfg) system specialArgs;
            modules = defaultModules ++ cfg.modules;
          }
        ) hostConfigs;
    in
    {
      packages.x86_64-linux.mitos = import ./programs/mitos {
        inherit inputs;
        pkgs = inputs.nixpkgs.legacyPackages.x86_64-linux;
      };

      formatter.x86_64-linux = inputs.nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree;

      nixosConfigurations = mkHost ./hosts/onyx/onyx.nix // mkHost ./hosts/sapphire/sapphire.nix;
    };
}
