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

        #programs
        amethyst-mod-manager
        bat
        beets
        brave
        btop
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
        niri
        noctalia
        ripgrep
        thunderbird
        xdg-mime
        yazi
        zellij
        zen-browser

        #services
        kdeconnect
        ssh
        wine-sni-bridge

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
        proton-vpn
        qbittorrent
        kdePackages.skanpage
        kdePackages.qtstyleplugin-kvantum
      ];

      home.stateVersion = "26.05";
    };
}
