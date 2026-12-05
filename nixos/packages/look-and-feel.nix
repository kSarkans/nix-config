{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    vanilla-dmz
  ];
}
