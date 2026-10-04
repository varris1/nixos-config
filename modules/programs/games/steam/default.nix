{
  flake.nixosModules.steam = { pkgs, ... }: {
    programs.steam = {
      enable = true;
      gamescopeSession.enable = true;
      package = pkgs.steam.override {
        extraPkgs = pkgs: [
          pkgs.freetype
        ];
      };
    };
  };

  flake.homeModules.steam = { pkgs, ... }: {
    home.packages = [
      pkgs.protontricks
    ];

    home.sessionVariables = {
      PROTON_USE_WOW64 = 1;
    };
  };
}
