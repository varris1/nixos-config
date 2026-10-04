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

        boot
        locale
        users

        #hardware
        bluetooth
        graphics
        udev
        uinput

        #programs
        fish
        fuse
        gamescope
        niri
        noctalia
        steam

        #security
        doas
        polkit
        sops
        rtkit

        #services
        avahi
        firewall
        flatpak
        gnome-keyring
        kmscon
        lact
        networkmanager
        openrgb
        pipewire
        power-profiles-daemon
        printing
        sane
        scx
        ssh
        udisks2
        virtualization

        #misc
        home-manager
        stylix
        xdg-portal
      ];

      networking.hostName = "arcturus"; # Define your hostname.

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
      ];

      system.stateVersion = "26.05";
    };
}
