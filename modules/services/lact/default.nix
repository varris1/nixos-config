{
  flake.nixosModules.lact = { pkgs, ... }: {
    services.lact.enable = true;

    environment.systemPackages = [
      pkgs.lact
    ];
  };
}
