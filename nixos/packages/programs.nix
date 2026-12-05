{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };

  services.emacs = {
    enable = true;
    package = pkgs.emacs-pgtk;
  };

  programs.gamemode.enable = true;
  programs.chromium.enable = true;
  programs.amnezia-vpn.enable = true;

  programs.steam = {
    enable = true;
    protontricks.enable = true;
    extraPackages = with pkgs; [
      vanilla-dmz
    ];
  };

  environment.systemPackages = with pkgs; [
    alacritty
    cloc # count lines of code
    zed-editor
    chromium
    telegram-desktop
    yandex-music
    obs-studio
    rocketchat-desktop
  ];
}
