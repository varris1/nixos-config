{ inputs, ... }:
{
  flake.homeModules.amethyst-mod-manager =
    { pkgs, ... }:
    {
      home.packages = [
        pkgs.amethyst-mod-manager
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
