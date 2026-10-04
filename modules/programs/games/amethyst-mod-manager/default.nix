{ inputs, ... }:
{
  flake.homeModules.amethyst-mod-manager =
    { pkgs, ... }:
    let
      # FIXME: Remove when PR 547296 lands in nixpkgs
      python3Packages = pkgs.python3Packages.overrideScope (
        final: prev: {
          libloot = final.callPackage (inputs.self + /packages/libloot/package.nix) { };
        }
      );

      amethyst-mod-manager = pkgs.callPackage (inputs.self + /packages/amethyst-mod-manager/package.nix) {
        inherit python3Packages;
      };
    in
    {

      home.packages = [
        amethyst-mod-manager
      ];

      # xdg.desktopEntries."io.github.Amethyst.ModManager" = {
      #   name = "Amethyst Mod Manager";
      #   comment = "Linux Mod Manager";
      #   exec = "steam-run amethyst-mod-manager %u";
      #   icon = "io.github.Amethyst.ModManager";
      #   categories = [
      #     "Game"
      #     "Utility"
      #   ];
      #   terminal = false;
      #   settings = {
      #     StartupWMClass = "amethyst-mod-manager";
      #   };
      # };

      xdg.mimeApps.defaultApplications = {
        "x-scheme-handler/nxm" = [ "io.github.Amethyst.ModManager.desktop" ];
        "x-scheme-handler/nxm-protocol" = [ "io.github.Amethyst.ModManager.desktop" ];
      };
    };
}
