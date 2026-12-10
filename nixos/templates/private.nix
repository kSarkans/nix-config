{ ... }

{
  imports = [
    ./displayManager/sddmAstro.nix
    ./noctalia.nix
  ];
  time.timeZone = "Europe/Moscow";
  users.users.<user>.description = "User Name";
}
