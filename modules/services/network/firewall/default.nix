{
  flake.nixosModules.firewall = {
    networking.firewall.enable = false;
  };
}
