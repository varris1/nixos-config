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
        self.homeModules.niri-binds
      ];

      home.packages = [
        pkgs.wl-clipboard-rs
        (pkgs.xwayland-satellite.overrideAttrs (
          final: old: {
            version = "0.8.3";
            src = old.src.override {
              tag = "v${final.version}";
              hash = "sha256-eFEjCCniMCKeWU0PcZNv+tDYe08SLFPjRplyPY8OFt4=";
            };

            cargoDeps = pkgs.rustPlatform.fetchCargoVendor {
              inherit (final) src;
              hash = "sha256-gMGFvnbxM3hD5fmkSimaFd87GEf6BXFe/MGjoS6VNVU=";
            };
          }
        ))
      ];

      wayland.windowManager.niri = {
        enable = true;
        # validation.enable = false;
      };

    };
}
