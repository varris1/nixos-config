{ self, inputs, ... }:
{
  flake.nixosConfigurations.terra = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };
    modules = [
      self.nixosModules.terraConfig
      self.nixosModules.terraDiskoConfig
      self.nixosModules.preservationConfig
      self.nixosModules.niri
      self.nixosModules.sops
      # self.nixosModules.terraDiskoConfig
      # self.nixosModules.terraPreservationConfig
    ];
  };

}
