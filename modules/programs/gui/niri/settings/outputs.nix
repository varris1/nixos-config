{
  flake.homeModules.niri-outputs = {
    wayland.windowManager.niri.settings.output = [
      {
        _args = [ "DP-1" ];
        position._props = {
          x = 0;
          y = 0;
        };
        focus-at-startup = [ ];
        variable-refresh-rate._props = {
          on-demand = true;
        };
      }
      {
        _args = [ "DP-2" ];
        position._props = {
          x = -2560;
          y = 0;
        };
        variable-refresh-rate._props = {
          on-demand = true;
        };
      }
    ];
  };
}
