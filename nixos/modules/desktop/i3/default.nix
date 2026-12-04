{ pkgs, lib, machine, inputs, ... }:

{
  services.displayManager.defaultSession = "xfce+i3";
  services.displayManager.autoLogin = lib.mkIf (machine.autoLogin != null) {
    enable = true;
    user = machine.autoLogin;
  };
  programs.i3lock = {
    enable = true;
    package = pkgs.i3lock-color;
  };
  security.pam.services = lib.mkIf machine.fingerprint {
    i3lock.fprintAuth = false;
    i3lock-color.fprintAuth = false;
  };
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
