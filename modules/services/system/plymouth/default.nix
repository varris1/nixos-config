{
  flake.nixosModules.plymouth = {
    boot.plymouth = {
      enable = true;
      theme = "bgrt";
    };

    stylix.targets.plymouth.enable = false;
  };
}
