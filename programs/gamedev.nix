{pkgs, ...}: let
in {
  environment.systemPackages = with pkgs; [
    godot
    aseprite
  ];
}
