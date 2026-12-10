{ pkgs, ... }:

{
  fonts.packages = with pkgs; [
    inter
    maple-mono.NF
    nerd-fonts.agave
    nerd-fonts.zed-mono
    nerd-fonts.fira-code
    nerd-fonts.bigblue-terminal
    nerd-fonts.jetbrains-mono
  ];
}
