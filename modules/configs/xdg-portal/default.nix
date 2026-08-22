{
  flake.nixosModules.xdg-portal = { pkgs, ... }: {
    xdg.portal = {
      enable = true;
      xdgOpenUsePortal = true;
      extraPortals = [
        pkgs.xdg-desktop-portal-gtk
        pkgs.xdg-desktop-portal-gnome
      ];
      config.common = {
        default = "gnome";
        # "org.freedesktop.impl.portal.AppChooser" = [ "gnome" ];
        # "org.freedesktop.impl.portal.OpenURI" = [ "gnome" ];
      };
    };

  };
}
