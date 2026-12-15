{
  inputs,
  pkgs,
  ...
}: {
  environment.systemPackages = [
    inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
  services.gvfs.enable = true;
}
