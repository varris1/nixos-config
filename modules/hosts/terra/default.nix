{ self, inputs, ... }: {
  flake.nixosConfigurations.terra = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };
    modules = [
      self.nixosModules.terraConfig
      self.diskoConfigurations.terra
    ];
  };

}
