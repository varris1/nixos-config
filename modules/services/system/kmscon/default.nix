{
  flake.nixosModules.kmscon = {
    services.kmscon = {
      enable = true;
      config = {
        hwaccel = true;
      };
    };
  };
}
