{ ... }:

{
  users.users."ksarkans" = {
    isNormalUser = true;
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
  };
}
