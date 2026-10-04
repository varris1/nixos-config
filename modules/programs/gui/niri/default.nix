{ self, inputs, ... }:
{
  flake.nixosModules.niri = {
    imports = [ inputs.niri.nixosModules.default ];

    programs.niri = {
      enable = true;
      withUWSM = true;
    };
  };

  flake.homeModules.niri =
    {
      pkgs,
      ...
    }:
    {
      imports = [
        inputs.niri.homeModules.default
        inputs.niri.homeModules.stylix

        self.homeModules.niri-settings
      ];

      home.packages = [
        pkgs.wl-clipboard-rs
        pkgs.xwayland-satellite
      ];

      wayland.windowManager.niri = {
        enable = true;
        # validation.enable = false;
      };

    };
}
