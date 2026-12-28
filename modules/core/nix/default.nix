{ inputs, ... }:
{
  flake.nixosModules.nix =
    {
      config,
      lib,
      ...
    }:
    {
      nix = {
        settings = {
          cores = 12;
          max-jobs = 4;

          nix-path = lib.mapAttrsToList (name: flake: "${name}=${flake.outPath}") inputs;
          experimental-features = [
            "nix-command"
            "flakes"
            "pipe-operators"
          ];
          auto-optimise-store = true;
          warn-dirty = false;
          trusted-users = [
            "@wheel"
          ];

          substituters = [
            "https://cache.nixos.org"
            "https://noctalia.cachix.org"
          ];

          trusted-public-keys = [
            "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
            "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
          ];

        };
        registry = lib.mapAttrs (_: flake: { inherit flake; }) inputs;
        channel.enable = false;

      };

      nixpkgs = {
        config = {
          allowUnfree = true;
        };
      };

      programs.nh = {
        enable = true;
        flake = "${config.users.users.manuel.home}/.nixconf";
        clean = {
          enable = true;
          extraArgs = "--keep 5 --keep-since 7d";
        };
      };

      documentation.enable = false;
    };

  flake.homeModules.nix = {
    programs.nix-index.enable = true;
    programs.nix-index-database.comma.enable = true;
  };
}
