{
  flake.nixosModules.nix = { inputs, lib, ... }: {
    nix = {
      gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 30d";
      };

      settings = {
        experimental-features = [
          "nix-command"
          "flakes"
          "pipe-operators"
        ];
        auto-optimise-store = true;
        warn-dirty = false;
      };
      nixPath = lib.mapAttrsToList (name: flake: "${name}=${flake.outPath}") inputs;
      channel.enable = false;

    };

    nixpkgs = {
      config = {
        allowUnfree = true;
        allowUnfreePredicate = (_: true);
      };
      overlays = [ inputs.firefox-addons.overlays.default ];
    };

    documentation.enable = false;
    documentation.nixos.enable = false;
  };

  flake.homeModules.nix = { config, ... }: {
    programs.nix-index.enable = true;
    programs.nix-index-database.comma.enable = true;

    programs.nh = {
      enable = true;
      flake = "${config.home.homeDirectory}/.nixconf";
    };
  };
}
