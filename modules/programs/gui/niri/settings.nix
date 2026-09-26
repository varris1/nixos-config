{
  flake.homeModules.niri-settings = {
    wayland.windowManager.niri.settings = {
      output = [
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

      input = {
        keyboard.xkb = {
          layout = "us";
          variant = "altgr-intl";
          options = "eurosign:e";
        };

        touchpad = {
          off = [ ];
        };

        mouse.accel-profile = "flat";

        focus-follows-mouse._props = {
          max-scroll-amount = "0%";
        };
      };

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

      window-rule = [
        {
          geometry-corner-radius = 20;
          clip-to-geometry = true;

          background-effect = {
            blur = true;
            xray = false;
          };
        }

        {
          match._props.app-id = "dev.noctalia.Noctalia";
          open-floating = true;
          default-column-width.fixed = 1080;
          default-window-height.fixed = 920;
        }

        {
          match = [
            { _props.app-id._raw = "r#\"^zen$\"#"; }
            { _props.app-id._raw = "r#\"^zen-beta$\"#"; }
            { _props.app-id._raw = "r#\"^zen-twilight$\"#"; }
          ];

          draw-border-with-background = false;
          open-maximized = true;
        }

        {
          match._props.app-id._raw = ''r#"^mpv$"#'';
          open-floating = true;
          default-column-width.fixed = 1920;
          default-window-height.fixed = 1080;
        }

        {
          match._props.app-id._raw = ''r#"^steam$"#'';
          open-floating = true;
          open-focused = true;
        }

        {
          match._props.app-id._raw = ''r#"^gamescope$"#'';
          open-fullscreen = true;
          open-on-output = "DP-1";
        }

        {
          match._props.title._raw = ''r#"^Guild Wars 2$"#'';
          open-fullscreen = true;
        }

        {
          match = [
            { _props.app-id._raw = "r#\"^steam_app_[0-9]+$\"#"; }
            { _props.app-id._raw = "r#\"^steam_app_default$\"#"; }
            { _props.app-id._raw = "r#\"^com\\.factorio\\.Factorio$\"#"; }
            { _props.app-id._raw = "r#\"^tf_linux64$\"#"; }
            { _props.app-id._raw = "r#\"^X4$\"#"; }
          ];
          variable-refresh-rate = true;
        }
      ];

      layer-rule = [
        {
          match._props.namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd)$";

          background-effect = {
            xray = false;
          };
        }

        {
          match._props.namespace = "^noctalia-backdrop";
          place-within-backdrop = true;
        }
      ];

      spawn-at-startup = [ "noctalia" ];
    };
  };
}
