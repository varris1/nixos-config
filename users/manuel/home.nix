{ self, inputs, ... }: {
  flake.homeModules.usersManuel =
    {
      config,
      pkgs,
      inputs,
      ...
    }:
    {
      imports = [
        inputs.nix-index-database.homeModules.default
      ]
      ++ (with self.homeModules; [
        beets
        fastfetch
        fastfetch
        fish
        ghostty
        git
        helix
        kew
        mpv
        niri
        noctalia
        xdg-mime
        yazi
        zellij
        zen-browser
      ]);

      qt.enable = true;

      programs.imv.enable = true;

      programs.discord.enable = true;

      programs.nix-index.enable = true;
      programs.nix-index-database.comma.enable = true;

      programs.fzf.enable = true;
      programs.bat.enable = true;
      programs.btop.enable = true;
      programs.ripgrep.enable = true;

      programs.thunderbird.enable = true;

      programs.nh = {
        enable = true;
        flake = "${config.home.homeDirectory}/.nixconf";
      };

      # programs.mangohud = {
      #   enable = true;
      #   settings = {
      #     fps_limit = 144;
      #     no_display = true;i
      #     fps_limit_method = "late";
      #   };
      # };
      # stylix.targets.mangohud.enable = false;

      services.kdeconnect = {
        enable = true;
        indicator = true;
      };

      home.packages = [
        pkgs.calcure
        pkgs.openmw
        pkgs.pavucontrol
        pkgs.proton-vpn
        pkgs.qbittorrent
        pkgs.desktop-file-utils
      ];

      home.pointerCursor.enable = true;
      stylix.targets.blender.enable = false;
      stylix.targets.vencord.enable = false;
      # xresources.properties = null;
      stylix.targets.xresources.enable = false;

      home.stateVersion = "26.05";
    };
}
