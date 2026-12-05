{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./host/current.nix

    ./users.nix
    ./basic.nix
    ./fonts.nix

    ./private/configuration.nix

    ./packages/core.nix
    ./packages/look-and-feel.nix
    ./packages/programs.nix

    ./desktop/current.nix

    ./system-state.nix
  ];
}
