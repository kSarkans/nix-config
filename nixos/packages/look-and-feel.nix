{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    vanilla-dmz
    bibata-cursors
    kdePackages.breeze
    kdePackages.breeze-icons
    kdePackages.breeze-gtk
  ];
}
