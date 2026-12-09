{ pkgs, ... }:

{

  programs.noctalia = {
    enable = true;
    # recommendedServices.enable = true;
  };
  programs.niri = {
    enable = true;
  };

  hardware.i2c.enable = true;
  boot.kernelModules = [ "i2c-dev" ];
  users.users.ksarkans.extraGroups = [ "i2c" ];

  environment.systemPackages = with pkgs; [
    xwayland-satellite
    ddcutil
  ];
}
