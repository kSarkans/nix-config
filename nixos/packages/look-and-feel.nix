{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    libsForQt5.qtstyleplugin-kvantum
    qt6Packages.qtstyleplugin-kvantum
    libsForQt5.qt5ct
    qt6Packages.qt6ct

    vanilla-dmz
    bibata-cursors
    kdePackages.breeze
    kdePackages.breeze-icons
    kdePackages.breeze-gtk
  ];
}
