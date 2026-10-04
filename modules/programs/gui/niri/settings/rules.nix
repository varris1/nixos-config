{
  flake.homeModules.niri-rules = {
    wayland.windowManager.niri.settings = {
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
    };

  };
}
