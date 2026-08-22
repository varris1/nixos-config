{ self, ... }: {
  flake.nixosModules.arcturusConfig =
    {
      pkgs,
      ...
    }:
    {
      imports = with self.nixosModules; [
        #core
        arcturusDisko
        arcturusPreservationConfig
        arcturusHardware

        nix
        boot
        locale
        users

        #hardware
        bluetooth
        graphics
        udev

        #services
        avahi
        gnome-keyring
        lact
        networking
        openrgb
        pipewire
        printing_scanning
        ssh

        #security
        sops
        doas
        polkit

        #misc
        xdg-portal
        noctalia
        stylix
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
        lm_sensors
        ripgrep
        fuse-overlayfs
      ];

      programs.mtr.enable = true;
      programs.git.enable = true;
      hardware.enableRedistributableFirmware = true;
      programs.nix-ld.enable = true;
      #services.kmscon.enable = true;

      system.stateVersion = "26.05";
    };
}
