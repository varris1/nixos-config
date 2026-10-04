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
        #core
        nix

        #desktop
        niri
        noctalia

        #programs
        amethyst-mod-manager
        bat
        beets
        brave
        btop
        cava
        discord
        fastfetch
        fish
        fzf
        ghostty
        git
        helix
        imv
        kew
        mpv
        ripgrep
        steam
        thunderbird
        xdg-mime
        yazi
        zellij
        zen-browser

        #services
        kdeconnect
        ssh
        wl-clip-persist
        # wine-sni-bridge

        #misc
        stylix
      ]);

      home.packages = with pkgs; [
        bitwarden-cli
        desktop-file-utils
        glib
        heroic
        mousai
        (openmw.overrideAttrs {
          version = "git";
          src = inputs.openmw-git;
        })
        pavucontrol
        protonplus
        proton-vpn
        qbittorrent
        kdePackages.skanpage
      ];

      home.stateVersion = "26.05";
    };
}
