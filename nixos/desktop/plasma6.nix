# Desktop environment configuration
# KDE Plasma 6

{ pkgs, ... }:

{
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;
  programs.kdeconnect.enable = true;
  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    kontact
    kmail
    akonadiconsole
  ];
  environment.systemPackages = with pkgs.kdePackages; [
    kate
    filelight
  ];
}
