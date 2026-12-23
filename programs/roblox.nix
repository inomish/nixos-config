{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    nightcap
  ];
}
