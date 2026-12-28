{
  flake.nixosModules.boot = { pkgs, ... }: {
    boot.loader.limine = {
      enable = true;
      secureBoot.enable = true;
      maxGenerations = 10;
      extraConfig = ''
        term_background: FF000000
      '';
      efiInstallAsRemovable = true;
    };

    boot.loader.timeout = 0;
    boot.loader.efi.canTouchEfiVariables = false;

    boot.kernelPackages = pkgs.linuxPackages_latest;

    boot.kernelModules = [
      "ntsync"
    ];

    boot.blacklistedKernelModules = [
      "ahci"
      "libahci"
    ];

    boot.extraModprobeConfig = ''
      options rtw89_pci disable_aspm_l1=y
      options rtw89_pci disable_aspm_l1ss=y
      options rtw89_pci disable_clkreq=y
      options rtw89pci disable_aspm_l1=y
      options rtw89pci disable_aspm_l1ss=y
      options rtw89pci disable_clkreq=y
      options cfg80211 ieee80211_regdom="AT"
    '';

    boot.kernelParams = [
      "quiet"
      "rd.udev.log_level=3"

      "zswap.enabled=1"
      "zswap.shrinker_enabled=1"

      "split_lock_detect=off" # prevent steam dmesg spam

      "usbcore.autosuspend=-1"
    ];

    boot.consoleLogLevel = 0;

    environment.systemPackages = [ pkgs.sbctl ];

  };
}
