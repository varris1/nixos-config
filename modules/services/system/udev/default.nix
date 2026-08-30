{
  flake.nixosModules.udev = {
    services.udev.extraRules = /* udev */ ''
      #fixes instant wakeup on gigabyte mobos
      ACTION=="add" SUBSYSTEM=="pci" ATTR{vendor}=="0x1022" ATTR{device}=="0x1483" ATTR{power/wakeup}="disabled"
    '';
  };
}
