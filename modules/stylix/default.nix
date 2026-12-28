{ inputs, ... }:
let
  stylixConfig = { pkgs, config, ... }: {
    enable = true;
    enableReleaseChecks = false;
    overlays.enable = false;
    # base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-mocha.yaml";
    base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-material-dark-medium.yaml";
    image = ./wallpapers/wallhaven-4g3gde.jpg;

    polarity = "dark";

    opacity.terminal = 0.9;
    opacity.applications = 0.9;
    opacity.popups = 0.9;

    cursor = {
      name = "Bibata-Modern-Ice";
      package = pkgs.bibata-cursors;
      size = 32;
    };

    fonts = {
      sansSerif = {
        package = pkgs.noto-fonts;
        name = "Noto Sans";
      };

      serif = config.stylix.fonts.sansSerif;

      monospace = {
        package = pkgs.jetbrains-mono;
        name = "JetBrains Mono";
      };

      sizes = {
        applications = 12;
        desktop = 12;
        popups = 12;
        terminal = 12;
      };
    };

    icons = {
      enable = true;
      package = pkgs.gruvbox-plus-icons;
      dark = "Gruvbox-Plus-Dark";
    };

    targets.kmscon.fonts.override = {
      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";
      };

      sizes.terminal = 22;
    };

    targets.limine.enable = false;
  };

in
{
  flake.nixosModules.stylix =
    {
      pkgs,
      config,
      ...
    }:
    {
      imports = [ inputs.stylix.nixosModules.default ];
      stylix = stylixConfig { inherit pkgs config; };
    };

  flake.homeModules.stylix = {
    stylix.targets.blender.enable = false;
    stylix.targets.rofi.enable = false;
    stylix.targets.vencord.enable = false;
    stylix.targets.xresources.enable = false;
    stylix.targets.river.enable = false;
  };
}
