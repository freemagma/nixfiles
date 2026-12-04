{ pkgs, lib, machine, ... }:

lib.mkMerge [
  {
    # command-not-found
    programs.command-not-found.enable = false;

    # Steam
    programs.steam.enable = true;
    programs.steam.gamescopeSession.enable = true;

    # opengl
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };

    # Sound
    services.pulseaudio.enable = false;
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings = {
        General = {
          Enable = "Source,Sink,Media,Socket";
        };
      };
    };
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

    # Scanner
    hardware.sane.enable = true;
    hardware.sane.dsseries.enable = true;
  }

  (lib.mkIf (machine.gpu == "intel") {
    hardware.graphics.extraPackages = [ pkgs.intel-media-driver ];
  })

  (lib.mkIf (machine.gpu == "nvidia") {
    services.xserver.videoDrivers = [ "nvidia" ];
    hardware.nvidia.open = false;
  })

  (lib.mkIf machine.fingerprint {
    services.fprintd.enable = true;
    powerManagement.resumeCommands = ''
      ${pkgs.systemd}/bin/systemctl try-restart fprintd.service
    '';
  })
]
