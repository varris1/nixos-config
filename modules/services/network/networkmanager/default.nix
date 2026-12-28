{
  flake.nixosModules.networkmanager = {
    networking.networkmanager.enable = true;
    hardware.wirelessRegulatoryDatabase = true;
  };
}
