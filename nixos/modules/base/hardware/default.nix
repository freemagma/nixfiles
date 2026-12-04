{ pkgs, lib, machine, ... }:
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
    extraPackages =
      lib.optionals (machine.gpu == "intel") [ pkgs.intel-media-driver ];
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
