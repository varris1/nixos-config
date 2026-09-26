{
  flake.nixosModules.polkit = {
    security.polkit = {
      enable = true;
      enablePkexecWrapper = true;
    };
  };
}
