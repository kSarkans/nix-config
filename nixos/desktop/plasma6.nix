# Desktop environment configuration
# KDE Plasma 6

{ pkgs, ... }:

{
  services.desktopManager.plasma6.enable = true;

  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    wlr.enable = true;
    extraPortals = with pkgs; [
      kdePackages.xdg-desktop-portal-kde
    ];
    config = {
      common = {
        "org.freedesktop.impl.portal.FileChooser" = [ "kde" ];
      };
    };
  };

  programs.kdeconnect.enable = true;

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    kontact
    kmail
    akonadiconsole
    kwalletmanager
  ];

  environment.systemPackages = with pkgs; [
    kdePackages.kate
    kdePackages.filelight
    kdePackages.kcalc
    haruna
  ];
}
