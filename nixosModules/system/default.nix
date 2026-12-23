{ ... }: {
  imports = [
    ./bootloader.nix
    ./nix.nix
    ./timezone.nix
    ./user.nix
    ./networking.nix
    {
      nixpkgs.config.allowUnfree = true;
      hardware.bluetooth.enable = true;
    }
  ];
}
