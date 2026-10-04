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
    boot.loader.efi.canTouchEfiVariables = false;

    # boot.kernelPackages = pkgs.linuxPackages_latest;
    boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest;

    boot.kernelModules = [
      "ntsync"
    ];

    boot.extraModprobeConfig = ''
      options rtw89_pci disable_aspm_l1=y
      options rtw89_pci disable_aspm_l1ss=y
      options rtw89_pci disable_clkreq=y
      options rtw89pci disable_aspm_l1=y
      options rtw89pci disable_aspm_l1ss=y
      options rtw89pci disable_clkreq=y
    '';

    boot.kernelParams = [
      "quiet"

      "zswap.enabled=1"
      "zswap.shrinker_enabled=1"

      "split_lock_detect=off" # prevent steam dmesg spam
    ];

    environment.systemPackages = [ pkgs.sbctl ];

  };
}
