{ ... }:

{
  imports = [
    ./hardware-configuration.nix

    ./system/host.nix
    ./system/users.nix
    ./system/basic.nix
    ./system/fonts.nix

    ./packages/core.nix
    ./packages/look-and-feel.nix
    ./packages/programs.nix

    ./private.nix

    ./system-state.nix
  ];
}
