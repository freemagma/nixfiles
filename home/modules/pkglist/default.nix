{ pkgs, system, machine, inputs, ... }:

let
  mypkgs = inputs.self.packages.${system};
in
{
  home.packages = with pkgs; [
    # system control
    pavucontrol

    # apps
    tts-mod-vault
    google-chrome
    libreoffice
    spotify
    discord
    gimp
    deluge
    calibre
    blender
    inkscape
    zoom-us
    mpv
    mgba
    prismlauncher
    cubiomes-viewer
    desmume
    mypkgs.crossfire
    # mypkgs.ingrid
    # suyu.packages.${system}.suyu

    # cmdline tools
    nvtopPackages.${machine.gpu}
    unar
    zathura
    ripgrep
    jq
    dust
    htop
    mupdf
    ffmpeg-full
    yt-dlp
    lftp
    rclone
    xclip
    inputs.claude-code-nix.packages.${system}.claude-code

    # ios
    libimobiledevice
    ifuse

    # controllers
    joycond

    # dev
    (python3.withPackages (ps:
      with ps; [
        ipython
        black
        isort
      ]))
    conda
    elan
  ];
}
