{ ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "kSarkans";
      };
      init.defaultBranch = "trunk";
    };
  };

  imports = [ ./private/git.nix ];
}
