{
  flake.nixosModules.gamemode = {
    programs.gamemode = {
      enable = true;
      enableRenice = true;

      settings = {
        general = {
          inhibit_screensaver = 1;
          renice = 5;
        };

        cpu = {
          pin_cores = "yes";
        };
      };
    };
  };
}
