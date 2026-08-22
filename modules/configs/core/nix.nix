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
            "https://attic.xuyh0120.win/lantian"
            "https://noctalia.cachix.org"
          ];

          trusted-public-keys = [
            "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
            "lantian:EeAUQ+W+6r7EtwnmYjeVwx5kOGEBpjlBfPlzGlTNvHc="
            "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
          ];

        };
        nixPath = lib.mapAttrsToList (name: flake: "${name}=${flake.outPath}") inputs;
        registry = lib.mapAttrs (_: flake: { inherit flake; }) inputs;
        channel.enable = false;

      };

      nixpkgs = {
        config = {
          allowUnfree = true;
          allowUnfreePredicate = (_: true);
        };
        overlays = [
          inputs.firefox-addons.overlays.default
          inputs.nix-cachyos-kernel.overlays.pinned
        ];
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
      documentation.nixos.enable = false;
    };

  flake.homeModules.nix = {
    programs.nix-index.enable = true;
    programs.nix-index-database.comma.enable = true;
  };
}
