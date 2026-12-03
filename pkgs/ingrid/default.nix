{ lib
, stdenv
, fetchurl
, autoPatchelfHook
, wrapGAppsHook3
, mesa
, alsa-lib
, at-spi2-atk
, cairo
, expat
, gtk3
, libdrm
, libgcc
, libxkbcommon
, nspr
, nss
, pango
, vivaldi-ffmpeg-codecs
, systemd
, libglvnd
, vulkan-loader
, libxcb
, libxcomposite
, libxdamage
, libxfixes
, libxrandr
}:

stdenv.mkDerivation {
  pname = "ingrid";
  version = "unstable";

  src = fetchurl {
    name = "ingrid.tar.gz";
    url = "https://releases.ingrid.cx/download/tar";
    sha256 = "sha256-I6aVVhRk3GAGGBGmhC1D2VzfPNUmwzwvF0oPStuNgtE=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
    wrapGAppsHook3
    mesa
  ];

  buildInputs = [
    alsa-lib
    at-spi2-atk
    cairo
    expat
    gtk3
    libdrm
    libgcc
    libxkbcommon
    nspr
    nss
    pango
    vivaldi-ffmpeg-codecs
  ];

  runtimeDependencies = [
    systemd
    libglvnd
    vulkan-loader
    libxcb
    libxcomposite
    libxdamage
    libxfixes
    libxrandr
  ];

  installPhase = ''
    mkdir -p $out/bin $out/opt/ingrid
    cp -rf * $out/opt/ingrid
    install -Dm755 Ingrid $out/opt/ingrid/Ingrid
    ln -s $out/opt/ingrid/Ingrid $out/bin/ingrid
  '';

  meta = {
    description = "Crossword construction program";
    homepage = "https://ingrid.cx";
    platforms = [ "x86_64-linux" ];
    mainProgram = "ingrid";
  };
}
