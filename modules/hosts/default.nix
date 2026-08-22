{ self, inputs, ... }: {
  flake.nixosConfigurations.arcturus = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.arcturusConfig
    ];
  };

}
