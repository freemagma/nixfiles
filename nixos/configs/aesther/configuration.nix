{ pkgs, ... }:

{
  networking.hostName = "aesther";

  boot.kernelPackages = pkgs.linuxPackages_latest;

  boot.initrd.luks.devices.cryptroot.device =
    "/dev/disk/by-uuid/bbf5c190-8ca7-4824-bb9b-2cf4ea6f1211";
  boot.resumeDevice = "/dev/mapper/vg-swap";

  services.fprintd.enable = true;
  services.fwupd.enable = true;

  system.stateVersion = "26.05";
}
