{ ... }:

{
  imports = [
    ./hardware-configuration.nix

    ./host/host.nix
    ./host/users.nix
    ./host/basic.nix
    ./host/fonts.nix

    ./packages/core.nix
    ./packages/look-and-feel.nix
    ./packages/programs.nix

    ./private.nix

    ./system-state.nix
  ];
}
