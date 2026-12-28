{
  flake.homeModules.discord = { config, ... }: {
    programs.discord.enable = true;
    home.file."${config.xdg.configHome}/discord/settings.json".enable = false;
  };
}
