{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "*" = {
        IdentityFile = "/run/secrets/ssh_private_keys/main";
        IdentitiesOnly = true;
        StrictHostKeyChecking = "accept-new";

        ForwardAgent = false;
        AddKeysToAgent = "no";

        UserKnownHostsFile = "~/.ssh/known_hosts";
        ServerAliveInterval = 60;
        ServerAliveCountMax = 3;

      };
    };
  };
}
