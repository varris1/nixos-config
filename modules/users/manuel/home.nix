{ self, ... }: {
  flake.homeModules.usersManuel =
    {
      pkgs,
      inputs,
      ...
    }:
    {
      imports = [
        inputs.nix-index-database.homeModules.default
      ]
      ++ (with self.homeModules; [
        amethyst-mod-manager
        beets
        fastfetch
        fish
        ghostty
        git
        helix
        kdeconnect
        kew
        mpv
        niri
        nix
        noctalia
        ssh
        xdg-mime
        yazi
        zellij
        zen-browser
      ]);

      qt.enable = true;

      programs.imv.enable = true;

      programs.discord.enable = true;

      programs.fzf.enable = true;
      programs.bat.enable = true;
      programs.btop.enable = true;
      programs.ripgrep.enable = true;

      programs.thunderbird.enable = true;

      # programs.mangohud = {
      #   enable = true;
      #   settings = {
      #     fps_limit = 144;
      #     no_display = true;i
      #     fps_limit_method = "late";
      #   };
      # };
      # stylix.targets.mangohud.enable = false;

      home.packages = with pkgs; [
        bitwarden-cli
        calcure
        desktop-file-utils
        mousai
        openmw
        pavucontrol
        proton-vpn
        qbittorrent
      ];

      home.sessionVariables = {
        PROTON_ENABLE_WAYLAND = 1;
        WAYLANDDRV_PRIMARY_MONITOR = "DP-1";
        PROTON_USE_WOW64 = 1;
      };

      home.pointerCursor.enable = true;
      stylix.targets.blender.enable = false;
      stylix.targets.vencord.enable = false;
      # xresources.properties = null;
      stylix.targets.xresources.enable = false;

      home.stateVersion = "26.05";
    };
}
