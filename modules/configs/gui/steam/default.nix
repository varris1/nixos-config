{
  flake.nixosModules.steam = { pkgs, ... }: {
    programs.steam = {
      enable = true;
      package = pkgs.steam.override {
        extraPkgs = pkgs: [
          pkgs.freetype
        ];
      };
    };
    hardware.steam-hardware.enable = true;
    environment.systemPackages = [ pkgs.steam-run ];

  };
}
