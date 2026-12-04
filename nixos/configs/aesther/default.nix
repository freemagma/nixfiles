{ self, home-manager, ... }:

self.lib.makeSystem {
  system = "x86_64-linux";

  machine = {
    netInterface = "wlp0s20f3";
    isLaptop = true;
    gpu = "intel";
    fingerprint = true;
    autoLogin = "cgunn";
  };

  modules = [
    home-manager.nixosModules.home-manager

    ./configuration.nix
    ./hardware-configuration.nix

  ] ++ (with self.nixosModules; [
    base
    desktop.i3

    overlays.conda
    overlays.catppuccin-gtk-macchiato-pink
    overlays.mgba-lua-5-3

    users.cgunn
  ]);
}
