{ pkgs, ... }:

{
  networking.hostName = "aesther";

  boot.kernelPackages = pkgs.linuxPackages_latest;

  boot.initrd.luks.devices.cryptroot.device =
    "/dev/disk/by-uuid/bbf5c190-8ca7-4824-bb9b-2cf4ea6f1211";
  boot.resumeDevice = "/dev/mapper/vg-swap";

  services.displayManager.autoLogin = {
    enable = true;
    user = "cgunn";
  };

  services.fprintd.enable = true;
  powerManagement.resumeCommands = ''
    ${pkgs.systemd}/bin/systemctl try-restart fprintd.service
  '';
  services.fwupd.enable = true;
  services.power-profiles-daemon.enable = true;
  systemd.services.charge-threshold = {
    wantedBy = [ "multi-user.target" ];
    after = [ "upower.service" ];
    wants = [ "upower.service" ];
    serviceConfig.Type = "oneshot";
    script = ''
      ${pkgs.systemd}/bin/busctl call org.freedesktop.UPower \
        /org/freedesktop/UPower/devices/battery_BAT0 \
        org.freedesktop.UPower.Device EnableChargeThreshold b true
    '';
  };

  services.logind.settings.Login.HandleLidSwitch = "suspend-then-hibernate";
  systemd.sleep.settings.Sleep.HibernateDelaySec = "1h";
  home-manager.users.cgunn.xfconf.settings.xfce4-power-manager = {
    "xfce4-power-manager/logind-handle-lid-switch" = true;
  };

  system.stateVersion = "26.05";
}
