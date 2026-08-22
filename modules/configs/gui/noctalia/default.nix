{ inputs, ... }:
{
  flake.nixosModules.noctalia = {
    imports = [ inputs.noctalia-greeter.nixosModules.default ];

    programs.noctalia-greeter.enable = true;
  };

  flake.homeModules.noctalia = {
    imports = [ inputs.noctalia.homeModules.default ];

    programs.noctalia.enable = true;
  };
}
