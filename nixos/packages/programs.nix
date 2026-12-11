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

  programs.obs-studio = {
    enable = true;
    package = (
      pkgs.obs-studio.override {
        cudaSupport = true;
      }
    );
    plugins = with pkgs.obs-studio-plugins; [
      wlrobs
      obs-backgroundremoval
      obs-pipewire-audio-capture
      obs-vaapi
      obs-gstreamer
      obs-vkcapture
    ];
  };

  environment.systemPackages = with pkgs; [
    alacritty
    kitty
    cloc # count lines of code
    zed-editor
    helix
    lldb
    chromium
    telegram-desktop
    yandex-music
    rocketchat-desktop
    valgrind
    kdePackages.kdenlive
  ];
}
