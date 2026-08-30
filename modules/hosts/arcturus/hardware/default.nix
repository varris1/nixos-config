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

      boot.initrd.availableKernelModules = [
        "nvme"
        "xhci_pci"
        "ahci"
        "usbhid"
        "usb_storage"
        "uas"
        "sd_mod"
      ];

      boot.kernelModules = [ "kvm-amd" ];
      boot.extraModulePackages = [ ];
      boot.supportedFilesystems = [ "fuse" ];
      boot.initrd.kernelModules = [ "amdgpu" ];

      hardware.amdgpu.initrd.enable = true;
      hardware.amdgpu.overdrive.enable = true;

      nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

      hardware.enableRedistributableFirmware = true;
      hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

    };
}
