{
  pkgs,
  ...
}:

{
  nixpkgs.config.allowUnfree = true;

  programs.zsh = {
    enable = true;
    ohMyZsh = {
      enable = true;
      theme = "bira";
      plugins = [
        "git"
        "z"
        "sudo"
      ];
    };
    shellAliases = {
      ll = "ls -lh --group-directories-first";
      la = "ls -lha --group-directories-first";
      fch = "fastfetch";
      cls = "clear && fastfetch";
    };
  };
  users.defaultUserShell = pkgs.zsh;

  services.flatpak.enable = true;
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  environment.systemPackages = with pkgs; [
    nixd
    nil
    micro
    git
    wget
    tree
    fastfetch
    pciutils
    gcc
    clang
    clang-tools
    gnumake
    xmake
    cmake
    odin
    ols
    rustup
    python3
    wineWow64Packages.stable
  ];
}
