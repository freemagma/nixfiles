{ self, home-manager, ... }:

self.lib.makeSystem {
  system = "x86_64-linux";

  machine = {
    netInterface = "wlan0";
    hasBattery = true;
    gpu = "intel";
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
