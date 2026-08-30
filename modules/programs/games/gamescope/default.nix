{
  flake.nixosModules.gamescope = {
    programs.gamescope = {
      enable = true;
      enableWsi = true;
      capSysNice = true;
    };
  };
}
