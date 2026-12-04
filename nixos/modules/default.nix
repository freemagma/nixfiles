inputs:

{
  base = ./base;
  desktop = import ./desktop;
  users = import ./users inputs;
  overlays = import ./overlays;
}
