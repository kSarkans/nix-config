{ pkgs, ... }:

{
  imports = [ ./displayManager/sddmAstro.nix ];

  programs.kdeconnect.enable = true;
  security.polkit.enable = true;
  services.gnome.gnome-keyring.enable = true;

  programs.uwsm = {
    enable = true;
  };

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    wlr.enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-hyprland
      kdePackages.xdg-desktop-portal-kde
    ];
    config = {
      hyprland = {
        "org.freedesktop.impl.portal.FileChooser" = [ "kde" ];
      };
    };
  };

  systemd.user.services.hyprpolkitagent = {
    description = "Hyprland Polkit Agent";
    wantedBy = [ "graphical-session.target" ];
    wants = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.hyprpolkitagent}/libexec/hyprpolkitagent";
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 10;
      Slice = "session.slice";
    };
  };

  services.hypridle.enable = true;
  programs.dconf.enable = true;

  environment.systemPackages = with pkgs; [
    # Necessary
    hyprpolkitagent
    mako
    hyprlauncher
    waybar
    wl-clipboard

    # Recommended
    hyprpaper
    hyprcursor
    hypridle
    hyprlock

    # KDE
    kdePackages.kio-extras
    kdePackages.dolphin
    kdePackages.kate
    kdePackages.filelight
    haruna

    # GNOME
    dconf-editor
  ];
}
