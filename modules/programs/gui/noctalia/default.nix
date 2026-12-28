{ inputs, ... }:
{
  flake.nixosModules.noctalia = {
    imports = [ inputs.noctalia-greeter.nixosModules.default ];

    services.displayManager.noctalia-greeter = {
      enable = true;
      passwordless-sync-users = [ "manuel" ];
      settings.output.scale = 1.0;
    };
  };

  flake.homeModules.noctalia = {
    imports = [ inputs.noctalia.homeModules.default ];

    programs.noctalia = {
      enable = true;
      settings = {
        shell.greeter_sync = {
          auto_sync = true;
          privilege_command = "pkexec";
        };
      };
    };
  };
}
