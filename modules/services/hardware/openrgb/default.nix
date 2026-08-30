{
  flake.nixosModules.openrgb = { pkgs, ... }: {
    services.hardware.openrgb = {
      enable = true;
      package = pkgs.openrgb-with-all-plugins;
    };

    boot.blacklistedKernelModules = [
      "spd5118"
      "ee1004"
      "eeprom"
    ]; # RAM bricking protection
  };
}
