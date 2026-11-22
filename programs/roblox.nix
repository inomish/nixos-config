{
  inputs,
  pkgs,
  ...
}: {
  environment.systemPackages = with pkgs; [
    inputs.mocktail.packages.${pkgs.stdenv.hostPlatform.system}.default
    vinegar
  ];
}
