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
        stylix

        #security
        doas
        polkit
        sops
        rtkit

        #services
        avahi
        firewall
        gnome-keyring
        kmscon
        lact
        networkmanager
        openrgb
        pipewire
        power-profiles-daemon
        printing
        sane
        ssh
        udisks2

        #misc
        xdg-portal
        home-manager
      ];

      networking.hostName = "arcturus"; # Define your hostname.

      environment.systemPackages = with pkgs; [
        fd
        file
        lm_sensors
      ];

      system.stateVersion = "26.05";
    };
}
