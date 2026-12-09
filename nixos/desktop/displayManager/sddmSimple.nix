{ ... }:

{
  services.displayManager.sddm.enable = true;
  security.pam.services.sddm.kwallet.enable = false;
  security.pam.services.sddm.enableGnomeKeyring = true;
}
