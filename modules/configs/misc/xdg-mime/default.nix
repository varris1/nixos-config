{ ... }:
{
  flake.homeModules.xdg-mime = {
    xdg.mimeApps = {
      enable = false;
      defaultApplications = {
      };
    };

  };
}
