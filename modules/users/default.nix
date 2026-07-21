{ self, inputs, ... }:
{
  imports = [ inputs.home-manager.flakeModules.home-manager ];
  flake.nixosModules.home-manager = { ... }: {
    imports = [
      inputs.home-manager.nixosModules.default
    ];
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      extraSpecialArgs = { inherit inputs; };
      users.manuel = self.homeModules.usersManuel;
    };
  };
}
