{ self, inputs, ... }: {
  flake.homeModules.usersManuel =
    {
      pkgs,
      ...
    }:
    {
      imports = [
        inputs.nix-index-database.homeModules.default
      ]
      ++ (with self.homeModules; [
        amethyst-mod-manager
        bat
        beets
        btop
        discord
        fastfetch
        fish
        fzf
        ghostty
        git
        helix
        imv
        kdeconnect
        kew
        mpv
        niri
        nix
        noctalia
        ripgrep
        ssh
        stylix
        thunderbird
        xdg-mime
        yazi
        zellij

        zen-browser
        brave
      ]);

      home.packages = with pkgs; [
        bitwarden-cli
        desktop-file-utils
        glib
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

      home.stateVersion = "26.05";
    };
}
