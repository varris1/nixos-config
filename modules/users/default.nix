{ self, inputs, ... }:
{
  imports = [ inputs.home-manager.flakeModules.home-manager ];

  flake.nixosModules.users = { pkgs, ... }: {
    users.mutableUsers = false;
    users.users.manuel = {
      isNormalUser = true;
      # initialPassword = "12345";
      extraGroups = [
        "uinput"
        "seat"
        "wheel"
        "networkmanager"
        "scanner"
        "lp"
      ];
      shell = pkgs.fish;
    };
  };

  flake.nixosModules.home-manager = {
    imports = [
      inputs.home-manager.nixosModules.default
    ];
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      extraSpecialArgs = { inherit inputs; };
      backupFileExtension = "hm-bak";

      users.manuel = self.homeModules.usersManuel;
    };
  };
}
