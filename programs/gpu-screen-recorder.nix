{
  programs.gpu-screen-recorder = {
    enable = true;
    ui.enable = true;
  };
  systemd.user.services.gpu-screen-recorder-ui = {
    wantedBy = ["graphical-session.target"];
  };
}
