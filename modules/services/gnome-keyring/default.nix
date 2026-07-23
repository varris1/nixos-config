{
  flake.nixosModules.gnome-keyring = { pkgs, ... }: {
    services.gnome.gnome-keyring.enable = true;
    programs.seahorse.enable = true;

    services.dbus.packages = [ pkgs.gcr ];
  };
}
