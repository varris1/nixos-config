{ ... }:
{
  flake.homeModules.ghostty = {
    programs.ghostty = {
      enable = true;
      systemd.enable = true;
      settings = {
        app-notifications = [ "no-clipboard-copy" ];
        confirm-close-surface = "false";
        copy-on-select = "clipboard";
        gtk-single-instance = true;
        quit-after-last-window-closed = false;
        scrollbar = "never";
        window-padding-x = 14;
        window-padding-y = 14;
      };
    };

  };
}
