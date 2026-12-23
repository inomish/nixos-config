{
  inputs,
  pkgs,
  ...
}:
{
  environment.systemPackages = [
    inputs.rusty-teams.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
