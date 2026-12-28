{ inputs, ... }:
{
  flake.homeModules.zen-browser = { pkgs, ... }: {
    imports = [ inputs.zen-browser.homeModules.default ];

    programs.zen-browser = {
      enable = true;
      setAsDefaultBrowser = true;
      profiles.nixos-profile = {
        settings = {
          "media.hardwaremediakeys.enabled" = false;
          "browser.translations.automaticallyPopup" = false;
          "signon.rememberSignons" = false;
          "signon.autofillForms" = false;
          "zen.theme.gradient.show-custom-colors" = true;
          # "zen.window-sync.enabled" = false;
        };

        extensions.packages = with pkgs.firefox-addons; [
          bitwarden
          blocktube
          darkreader
          # dearrow
          enhancer-for-youtube
          istilldontcareaboutcookies
          return-youtube-dislikes
          sponsorblock
          startpage-private-search
          ublock-origin
          violentmonkey
          youtube-shorts-block
        ];

        mods = [
        ];
      };
    };
    stylix.targets.zen-browser.profileNames = [ "nixos-profile" ];
    # stylix.targets.zen-browser.enableCss = false;
  };
}
