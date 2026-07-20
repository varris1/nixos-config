{ ... }: {
  flake.nixosModules.steam = { pkgs, ... }: {
    programs.steam = {
      enable = true;
      package = pkgs.steam.override {
        extraEnv = {
          RADV_EXPERIMENTAL = "heap";
          PROTON_ENABLE_WAYLAND = 1;
          WAYLANDDRV_PRIMARY_MONITOR = "DP-1";
          PROTON_USE_WOW64 = 1;
        };
      };
    };
    hardware.steam-hardware.enable = true;

  };
}
