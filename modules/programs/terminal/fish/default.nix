{
  flake.nixosModules.fish = {
    programs.fish.enable = true;
  };

  flake.homeModules.fish = {
    programs.fish = {
      enable = true;
      functions.fish_greeting = "";
      shellAliases = {
        ec = "hx ~/.nixconf";
        rebuild = "nh os switch ~/.nixconf";
        update = "nh os switch ~/.nixconf --update";
        ff = "fastfetch";
      };
    };

    programs.starship = {
      enable = true;

      settings = {
        line_break.disabled = true;
        cmd_duration.disabled = true;
      };
    };

    programs.eza = {
      enable = true;
      icons = "auto";
    };

    programs.zoxide = {
      enable = true;
      options = [
        "--cmd cd"
      ];
    };
  };
}
