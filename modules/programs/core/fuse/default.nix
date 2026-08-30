{
  flake.nixosModules.fuse = {
    programs.fuse = {
      enable = true;
      userAllowOther = true;
    };
  };
}
