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
        # niri
        umbriel
        noctalia

        #programs
        amethyst-mod-manager
        bat
        beets
        # brave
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
        luciole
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
        kdePackages.skanpage
        mousai
        openmw
        (pkgs.symlinkJoin {
          name = "orca-slicer";
          paths = [ pkgs.orca-slicer ];
          buildInputs = [ pkgs.makeBinaryWrapper ];
          postBuild = ''
            wrapProgram $out/bin/orca-slicer \
              --set GDK_BACKEND x11
          '';
        })
        pavucontrol
        protonplus
        # proton-vpn
        qbittorrent
        qidi-studio
        zenity
      ];

      home.stateVersion = "26.05";
    };
}
