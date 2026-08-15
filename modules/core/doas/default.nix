{
  flake.nixosModules.doas = {
    security.sudo.enable = false;
    security.doas = {
      enable = true;
      extraRules = [
        {
          users = [ "manuel" ];
          keepEnv = false;
          persist = true;
        }
      ];
    };

  };
}
