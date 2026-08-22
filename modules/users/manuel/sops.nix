{ inputs, ... }:
{
  flake.nixosModules.sops =
    {
      pkgs,
      config,
      ...
    }:
    {
      imports = [
        inputs.sops.nixosModules.sops
      ];

      environment.systemPackages = [ pkgs.sops ];

      sops.defaultSopsFile = ../../../secrets.yaml;
      sops.defaultSopsFormat = "yaml";
      sops.age.keyFile = "/persist/home/manuel/.config/sops/age/keys.txt";

      sops.secrets."user_login_passwords/manuel".neededForUsers = true;
      sops.secrets."ssh_private_keys/github" = {
        owner = "manuel";
        group = "users";
        mode = "0600";
      };

      users.users.manuel.hashedPasswordFile = config.sops.secrets."user_login_passwords/manuel".path;

    };
}
