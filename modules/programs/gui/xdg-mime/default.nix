{
  flake.homeModules.xdg-mime = { pkgs, ... }: {
    xdg.mimeApps = {
      enable = true;
      defaultApplications = {
        "inode/directory" = [ "luciole.desktop" ];
      };
      associations.added = {
        "x-scheme-handler/terminal" = "ghostty.desktop";
      };
    };
    home.packages = [
      pkgs.handlr-regex
      (pkgs.writeShellScriptBin "xdg-open" ''handlr open "$@"'')
      (pkgs.writeShellScriptBin "xterm" "handlr launch x-scheme-handler/terminal -- \"$@\"")
    ];

  };
}
