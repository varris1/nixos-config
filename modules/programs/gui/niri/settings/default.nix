{ self, ... }: {
  flake.homeModules.niri-settings = {
    imports = [
      self.homeModules.niri-binds
      self.homeModules.niri-inputs
      self.homeModules.niri-outputs
      self.homeModules.niri-rules

    ];

    wayland.windowManager.niri.settings = {
      gestures.hot-corners.off = [ ];

      layout = {
        gaps = 16;
        preset-column-widths._children = [
          { proportion = 0.33333; }
          { proportion = 0.5; }
          { proportion = 0.66667; }
          { proportion = 1.0; }
        ];

        focus-ring.width = 2;
        border.off = [ ];

        shadow = {
          on = [ ];
          softness = 20;
          spread = 6;
          offset._props = {
            x = 0;
            y = 5;
          };
        };
      };

      prefer-no-csd = [ ];
      debug.honor-xdg-activation-with-invalid-serial = [ ];
      # debug.skip-cursor-only-updates-during-vrr = [ ];

      hotkey-overlay.skip-at-startup = [ ];

      spawn-at-startup = [
        "uwsm"
        "app"
        "--"
        "noctalia"
        "-d"
      ];
    };
  };
}
