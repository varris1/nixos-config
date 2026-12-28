{ ... }:
{
  flake.nixosModules.arcturusHardware =
    {
      config,
      lib,
      modulesPath,
      ...
    }:

    {
      imports = [
        (modulesPath + "/installer/scan/not-detected.nix")
      ];

      boot.initrd = {
        includeDefaultModules = false;
        availableKernelModules = [
          "nvme"
          "btrfs"
          "xhci_pci"
          "usbhid"
          "hid_generic"
          "sd_mod"
        ];
      };

      boot.kernelModules = [ "kvm-amd" ];
      boot.extraModulePackages = [ ];
      boot.supportedFilesystems = [ "fuse" ];

      hardware.amdgpu.initrd.enable = true;
      hardware.amdgpu.overdrive.enable = true;

      boot.kernelParams = [
      ];

      nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

      hardware.enableRedistributableFirmware = true;
      hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

    };
}
