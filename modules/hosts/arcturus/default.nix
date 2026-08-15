{ self, inputs, ... }: {
  flake.nixosConfigurations.arcturus = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs; };
    modules = [
      self.nixosModules.arcturusConfig
      self.diskoConfigurations.arcturus
    ];
  };

}
