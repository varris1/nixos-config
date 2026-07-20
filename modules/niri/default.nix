{ self, ... }:
{
  flake.nixosModules.niri = { pkgs, inputs, ... }: {
    imports = [ inputs.niri.nixosModules.default ];

    programs.niri = {
      enable = true;
      withUWSM = true;
    };
  };

  flake.homeModules.niri = { pkgs, inputs, ... }: {
    imports = [
      inputs.niri.homeModules.default
      inputs.niri.homeModules.stylix
      inputs.noctalia.homeModules.default

      self.homeModules.niriSettings
      self.homeModules.niriBinds
    ];

    home.packages = [
      pkgs.wl-clipboard-rs
      pkgs.xwayland-satellite
    ];

    programs.noctalia.enable = true;

    wayland.windowManager.niri = {
      enable = true;
      # validation.enable = false;
    };

  };
}
