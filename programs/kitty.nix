{
  inputs,
  pkgs,
  ...
}: let
  kittyWrapped = inputs.wrapper-modules.wrappers.kitty.wrap {
    inherit pkgs;
    settings = {
      include = "${inputs.kitty-nord}/nord.conf";
      cursor_shape = "beam";

      confirm_os_window_close = "0";

      active_tab_foreground = "#2e3440";
      active_tab_background = "#88c0d0";
      inactive_tab_foreground = "#4c566a";
      inactive_tab_background = "#3b4252";
      active_border_color = "#3b4252";
      inactive_border_color = "#2e3440";
      enabled_layouts = "splits";
    };
    keybindings = {
      "ctrl+shift+enter" = "no_op";

      "ctrl+shift+h" = "no_op";
      "ctrl+shift+l" = "no_op";

      "ctrl+shift+t" = "no_op";

      "f12>f12" = "send_key f12";

      "f12>u" = "launch --location=vsplit --cwd=current";
      "f12>v" = "launch --location=hsplit --cwd=current";

      "f12>n" = "next_tab";
      "f12>p" = "previous_tab";
      "f12>c" = "new_tab";

      "f12>w" = "close_window";

      "f12>h" = "neighboring_window left";
      "f12>j" = "neighboring_window bottom";
      "f12>k" = "neighboring_window top";
      "f12>l" = "neighboring_window right";

      "f12>shift+h" = "resize_window narrower 5";
      "f12>shift+j" = "resize_window shorter 5";
      "f12>shift+k" = "resize_window taller 5";
      "f12>shift+l" = "resize_window wider 5";
    };
  };
in {
  environment.systemPackages = [
    kittyWrapped
    pkgs.wl-clipboard
  ];
}
