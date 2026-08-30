{
  flake.nixosModules.ssh = {
    services.openssh.enable = true;
  };

  flake.homeModules.ssh = { osConfig, ... }: {
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings = {
        "github.com" = {
          hostname = "github.com";
          user = "git";
          identityFile = osConfig.sops.secrets."ssh_private_keys/github".path;
        };
      };
    };
  };
}
