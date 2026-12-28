{
  flake.nixosModules.locate = { pkgs, ... }: {
    services.locate = {
      enable = true;
      package = pkgs.plocate;
      interval = "daily";
    };
  };
}
