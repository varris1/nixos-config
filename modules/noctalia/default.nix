{ ... }: {
  flake.nixosModules.noctalia = { inputs, ... }: {
    imports = [ inputs.noctalia-greeter.nixosModules.default ];
    programs.noctalia-greeter.enable = true;
  };

  flake.homeModules.noctalia = { inputs, ... }: {
    imports = [ inputs.noctalia.homeModules.default ];
    programs.noctalia.enable = true;
  };
}
