{
  boot.loader.systemd-boot.enable = true;
  boot.loader.timeout = 1;
  boot.kernelParams = [ "quiet" ];
  boot.consoleLogLevel = 3;
  boot.initrd.verbose = false;
  boot.loader.efi.canTouchEfiVariables = true;
}
