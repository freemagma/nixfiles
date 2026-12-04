{ pkgs, inputs, ... }:

{
  services.displayManager.defaultSession = "xfce+i3";
  services.libinput.touchpad.naturalScrolling = true;
  programs.i3lock = {
    enable = true;
    package = pkgs.i3lock-color;
  };
  security.pam.services.i3lock.rules.auth.fprintd.order = 11750;
  security.pam.services.i3lock-color.rules.auth.fprintd.order = 11750;
  services.xserver = {
    enable = true;
    xkb.layout = "us";

    displayManager.lightdm = {
      enable = true;
      background = "${inputs.self}/wallpapers/ghostly_gate_2560x1440.jpg";
      greeters.gtk.theme = {
        package = pkgs.catppuccin-gtk;
        name = "catppuccin-gtk";
      };
    };

    desktopManager = {
      xterm.enable = false;
      xfce = {
        enable = true;
        noDesktop = true;
        enableXfwm = false;
        enableScreensaver = false;
      };
    };

    windowManager.i3 = {
      enable = true;
      package = pkgs.i3;
    };
  };
}
