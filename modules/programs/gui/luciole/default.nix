{ inputs, ... }:
{
  flake.homeModules.luciole = { config, ... }: {
    imports = [ inputs.luciole.homeModules.default ];

    programs.luciole = {
      enable = true;
    };
  };
}
