{
  flake.nixosModules.steam = { pkgs, ... }: {
    programs.steam = {
      enable = true;
      gamescopeSession.enable = true;
      package = pkgs.steam.override {
        extraPkgs = pkgs: [
          pkgs.freetype
        ];
        extraEnv = {
          PROTON_ENABLE_WAYLAND = 1;
          WAYLANDDRV_PRIMARY_MONITOR = "DP-1";
          PROTON_USE_WOW64 = 1;
        };
      };
    };
  };
}
