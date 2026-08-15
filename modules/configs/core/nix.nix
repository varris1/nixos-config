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
      overlays = [
        inputs.firefox-addons.overlays.default

        (final: prev: {
          pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
            (python-final: python-prev: {
              nanoemoji = python-prev.nanoemoji.overrideAttrs (oldAttrs: {
                src = oldAttrs.src.override {
                  hash = "sha256-FysyKC01XBnRiur5RR9fcsTxQqE8x0JJHSoe3q6JtKc=";
                };
              });
            })
          ];
        })
      ];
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
