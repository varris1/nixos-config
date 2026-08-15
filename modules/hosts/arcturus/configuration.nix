{ self, ... }: {
  flake.nixosModules.arcturusConfig =
    {
      pkgs,
      ...
    }:
    {
      imports = with self.nixosModules; [
        #core
        arcturusPreservationConfig
        arcturusHardware
        nix
        boot
        doas
        locale
        nix
        udev
        users

        #hardware
        bluetooth
        graphics

        #services
        avahi
        gnome-keyring
        pipewire
        networking
        openrgb
        printing_scanning

        sops
        noctalia
        stylixConfig
        steam
        niri

        home-manager
      ];

      # boot.loader.systemd-boot.enable = true;
      # boot.loader.systemd-boot.configurationLimit = 10;
      networking.hostName = "arcturus"; # Define your hostname.

      fonts.packages = [
        pkgs.noto-fonts
        pkgs.noto-fonts-color-emoji
      ];

      services.udisks2.enable = true;
      security.polkit = {
        enable = true;
        extraConfig = ''
          polkit.addRule(function(action, subject) {
             if (action.id == "org.noctalia.greeter.apply-appearance" &&
                 subject.isInGroup("wheel")) {
               return polkit.Result.YES;
             }
           });
        '';
      };

      security.rtkit.enable = true;

      programs.dconf.enable = true;

      programs.fuse.enable = true;
      programs.fuse.userAllowOther = true;

      programs.fish.enable = true;

      hardware.uinput.enable = true;
      programs.gamescope = {
        enable = true;
        enableWsi = true;
        capSysNice = true;
      };

      programs.appimage = {
        enable = true;
        binfmt = true;
      };

      services.power-profiles-daemon.enable = true;

      environment.systemPackages = with pkgs; [
        fd
        file
        helix
        lm_sensors
        ripgrep
        sbctl
        sops
        steam-run
        fuse-overlayfs
      ];

      programs.mtr.enable = true;

      programs.git.enable = true;

      services.openssh.enable = true;

      hardware.enableRedistributableFirmware = true;

      xdg.portal = {
        enable = true;
        xdgOpenUsePortal = true;
        extraPortals = [
          pkgs.xdg-desktop-portal-gtk
          pkgs.xdg-desktop-portal-gnome
        ];
        config.common = {
          default = "gnome";
          # "org.freedesktop.impl.portal.AppChooser" = [ "gnome" ];
          # "org.freedesktop.impl.portal.OpenURI" = [ "gnome" ];
        };
      };

      programs.nix-ld.enable = true;

      services.seatd.enable = true;
      #services.kmscon.enable = true;

      system.stateVersion = "26.05";
    };
}
