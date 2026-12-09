{ lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    sddm-astronaut
  ];
  services.displayManager.sddm = lib.mkForce {
    enable = true;
    package = pkgs.kdePackages.sddm;
    extraPackages = with pkgs; [
      kdePackages.qtmultimedia
    ];
    theme = "sddm-astronaut-theme";
  };
  security.pam.services.sddm.kwallet.enable = false;
  security.pam.services.sddm.enableGnomeKeyring = true;
}
