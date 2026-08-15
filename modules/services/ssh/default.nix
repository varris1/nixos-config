{
  flake.homeModules.ssh = { osConfig, ... }: {
    programs.ssh = {
      enable = true;
      matchBlocks = {
        "github.com" = {
          hostname = "github.com";
          user = "git";
          identityFile = osConfig.sops.secrets."ssh_private_keys/github".path;
        };
      };
    };
  };
}
