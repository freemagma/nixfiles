{ pkgs, ... }:

{
  # CUPS
  services.printing.enable = true;
  services.printing.drivers = [ pkgs.hplip ];
  services.printing.cups-pdf.enable = true;

  # OpenSSH
  services.openssh.enable = true;

  # blueman
  services.blueman.enable = true;

  # Docker
  virtualisation.docker.enable = true;
  virtualisation.docker.enableOnBoot = false;
  virtualisation.docker.package = pkgs.docker_29;

  # mullvad
  services.mullvad-vpn.enable = true;
  services.mullvad-vpn.package = pkgs.mullvad-vpn;

  # usbmuxd
  services.usbmuxd.enable = true;

  services.fwupd.enable = true;
}
