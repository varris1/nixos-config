{
  flake.homeModules.mangohud = {
    programs.mangohud = {
      enable = true;
      settings = {
        fps_limit = 144;
        no_display = true;
        fps_limit_method = "late";
      };
    };
    stylix.targets.mangohud.enable = false;
  };
}
