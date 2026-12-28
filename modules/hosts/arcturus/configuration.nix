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
        arcturusHardware
        arcturusPreservationConfig

        nix
        nix-ld
        overlays

        boot
        locale
        users

        #hardware
        bluetooth
        graphics
        udev
        uinput
        upower

        #programs
        fish
        fuse
        gamemode
        gamescope
        # niri
        umbriel
        noctalia
        steam
        ydotool

        #security
        doas
        polkit
        sops
        rtkit

        #services
        appimage
        avahi
        firewall
        flatpak
        gnome-keyring
        kmscon
        lact
        locate
        networkmanager
        openrgb
        pipewire
        plymouth
        power-profiles-daemon
        printing
        sane
        scx
        ssh
        udisks2
        # virtualization

        #misc
        home-manager
        stylix
        xdg-portal
      ];

      networking.hostName = "arcturus";

      environment.sessionVariables = {
      };

      environment.systemPackages = with pkgs; [
        android-tools
        fd
        file
        lm_sensors
        dmidecode
        inxi
        amdtop
        pciutils
        usbutils
        kdiskmark
      ];

      system.stateVersion = "26.05";
    };
}
