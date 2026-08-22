{
  flake.homeModules.mpv = { pkgs, ... }: {
    programs.mpv = {
      enable = false; # enable later when package builds again
      config = {
        hwdec = "auto";
        osc = false; # is replaced by the thumbnail script
        force-window = true;
      };
      scripts = [
        pkgs.mpvScripts.thumbnail
      ];
    };
  };
}
