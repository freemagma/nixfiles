{ pkgs, ... }:

let
  scid-vs-pc = pkgs.scid-vs-pc.overrideAttrs (old: {
    configureFlags =
      builtins.filter (f: f != "--enable-stubs") old.configureFlags;
  });
in
{
  home.packages = [ scid-vs-pc pkgs.stockfish ];
}
