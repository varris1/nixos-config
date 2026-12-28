{ inputs, ... }:
{
  flake.nixosModules.umbriel = {
    imports = [ inputs.umbriel.nixosModules.default ];
    programs.umbriel.enable = true;
  };

  flake.homeModules.umbriel =
    {
      pkgs,
      config,
      lib,
      ...
    }:
    {
      imports = [ inputs.umbriel.homeModules.default ];
      programs.umbriel = {
        enable = true;
        settings = {
          general = {
            autostart = [ "noctalia" ];
            xwayland_primary_output = "DP-1";
          };

          input = {
            keyboard = {
              layout = "us";
              variant = "altgr-intl";
            };

            mouse = {
              accel_profile = "flat";
            };

            focus = {
              follows_mouse = "sloppy";
              hover_raises = false;
              refocus_raises = false;
            };
          };

          output = {
            "DP-1" = {
              position = [
                2560
                0
              ];
              vrr = "fullscreen";
            };

            "DP-2" = {
              position = [
                0
                0
              ];
              vrr = "fullscreen";
            };
          };

          layout = {
            gap = 16;
            mode = "scrolling";
            extent_presets = [
              0.333
              0.5
              0.667
            ];
            client_maximize = "column";
            scrolling = {
              default_extent_fraction = 0.5;
            };
          };

          keybinds = {
            "Mod+Left" = "window-focus-left";
            "Mod+Down" = "window-focus-down";
            "Mod+Up" = "window-focus-up";
            "Mod+Right" = "window-focus-right";
            "Mod+H" = "window-focus-left";
            "Mod+J" = "window-focus-down";
            "Mod+K" = "window-focus-up";
            "Mod+L" = "window-focus-right";
            "Mod+F1" = "window-focus-next";
            "Mod+Shift+Left" = "column-move-left";
            "Mod+Shift+Down" = "window-move-down";
            "Mod+Shift+Up" = "window-move-up";
            "Mod+Shift+Right" = "column-move-right";

            "Mod+Shift+F" = "window-toggle-fullscreen";

            "Mod+R" = "window-cycle-primary-extent";
            "Mod+Shift+R" = "window-cycle-primary-extent-back";

            "Mod+Minus" = "window-modify-primary-extent -0.02";
            "Mod+Equal" = "window-modify-primary-extent +0.02";
            "Mod+Ctrl+Minus" = "window-modify-secondary-extent -0.02";
            "Mod+Ctrl+Equal" = "window-modify-secondary-extent +0.02";

            "Mod+BracketLeft" = "window-consume-left";
            "Mod+BracketRight" = "window-consume-right";
            "Mod+Ctrl+BracketLeft" = "window-move-left";
            "Mod+Ctrl+BracketRight" = "window-move-right";

            "Mod+Shift+Q" = "window-close";
            "Mod+Shift+Space" = "window-toggle-floating";
            "Mod+Tab" = "overview-toggle";

            #Scratchpad
            "Mod+S" = "scratchpad-toggle";
            "Mod+Shift+S" = "window-move-to-scratchpad";

            #Workspaces
            "Mod+1" = "workspace-switch --index 1";
            "Mod+2" = "workspace-switch --index 2";
            "Mod+3" = "workspace-switch --index 3";
            "Mod+4" = "workspace-switch --index 4";
            "Mod+5" = "workspace-switch --index 5";
            "Mod+6" = "workspace-switch --index 6";
            "Mod+7" = "workspace-switch --index 7";
            "Mod+8" = "workspace-switch --index 8";
            "Mod+9" = "workspace-switch --index 9";
            "Mod+Shift+1" = "window-move-to-workspace --index 1";
            "Mod+Shift+2" = "window-move-to-workspace --index 2";
            "Mod+Shift+3" = "window-move-to-workspace --index 3";
            "Mod+Shift+4" = "window-move-to-workspace --index 4";
            "Mod+Shift+5" = "window-move-to-workspace --index 5";
            "Mod+Shift+6" = "window-move-to-workspace --index 6";
            "Mod+Shift+7" = "window-move-to-workspace --index 7";
            "Mod+Shift+8" = "window-move-to-workspace --index 8";
            "Mod+Shift+9" = "window-move-to-workspace --index 9";

            #Multimedia Keys
            "XF86AudioRaiseVolume" = "spawn wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1+ -l 1.0";
            "XF86AudioLowerVolume" = "spawn wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1-";
            "XF86AudioMute" = "spawn wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
            "XF86AudioPlay" = "spawn ${lib.getExe pkgs.playerctl} play-pause";
            "XF86AudioStop" = "spawn ${lib.getExe pkgs.playerctl} stop";
            "XF86AudioPrev" = "spawn ${lib.getExe pkgs.playerctl} previous";
            "XF86AudioNext" = "spawn ${lib.getExe pkgs.playerctl} next";

            #Misc
            "Mod+Return" = "spawn ghostty +new-window";
            "Mod+D" = "spawn noctalia msg panel-toggle launcher";
            "Mod+Q" = "spawn ${lib.getExe config.programs.zen-browser.package}";
            "Mod+E" = "spawn luciole";
            "Mod+X" = "spawn ghostty -e yazi";
            "Mod+Z" = "spawn ghostty -e btop";

            "Print" = {
              action = "submap screenshot";
              repeat = false;
            };
            "submap[screenshot],Print" = {
              action = "screenshot-output";
              release = "submap reset";
            };
            "submap[screenshot],R" = {
              action = "screenshot-region";
              release = "submap reset";
            };
            "submap[screenshot],A" = {
              action = "screenshot-all";
              release = "submap reset";
            };
            "submap[screenshot],W" = {
              action = "screenshot-window";
              release = "submap reset";
            };
            "submap[screenshot],Escape" = "submap reset";
          };

          appearance = {
            border_width = 2;
            outer_border_width = 0;
            drag_opacity = 1.0;

            title_bar = {
              # mode = "negotiated";
            };

            blur = {
              enabled = true;
              passes = 2;
              radius = 2;
              noise = 0.02;
              saturation = 1.5;
              brightness = 1.0;
              contrast = 1.0;
            };
          };

          colors.border = {
            focused = "#${config.lib.stylix.colors.base0D}";
            unfocused = "#${config.lib.stylix.colors.base02}";
          };

          window_rule = [
            {
              corner_radius = 20;
              blur = true;
            }
            {
              match.is_alone = true;
              default_maximize = true;
            }
            {
              match.app_id = "^com.mitchellh.ghostty$";
              blur_client_requests = false;
              blur_optimized = false;
            }
          ];

          layer_rule = [
            {
              match.namespace = "^noctalia-(bar-[^''\"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[^''\"]*)$";
              blur = true;
              blur_ignore_alpha = 0.4;
              blur_popups = true;
            }
            {
              match.namespace = "^noctalia-(notification|dock|panel|attached-panel|osd)$";
              blur_optimized = false;
            }
          ];
        };
      };
    };
}
