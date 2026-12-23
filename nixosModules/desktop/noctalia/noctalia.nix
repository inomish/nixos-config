{
  inputs,
  lib,
  pkgs,
  ...
}:
{
  programs.noctalia = {
    enable = true;
    package = inputs.wrapper-modules.wrappers.noctalia.wrap {
      inherit pkgs;
      settings = lib.importTOML ./settings.toml;
    };
    recommendedServices.enable = true;
    systemd.enable = true;
  };

  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      cursor.size = 24;
      keyboard.layout = "us";
      cursorTheme = {
        package = pkgs.bibata-cursors;
        name = "Bibata-Modern-Classic";
      };
    };
  };

  environment.etc."wallpaper.png" = {
    source = ./lightblue.png;
  };
}
