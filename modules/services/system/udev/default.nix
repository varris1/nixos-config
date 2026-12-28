{
  flake.nixosModules.udev = {
    services.udev.extraRules = /* udev */ ''
      ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x1022", ATTR{device}=="0x43f4", ATTR{power/wakeup}="disabled"
      ACTION=="add|bind", SUBSYSTEM=="pci", DRIVER=="xhci_hcd|xhci-pci-prom21", KERNEL=="0000:16:00.0", ATTR{power/wakeup}="disabled"

      # Disable wakeup for NEO75 2.4G keyboard receiver regardless of USB port
      ACTION=="add|bind", SUBSYSTEM=="usb", ATTR{idVendor}=="36b0", ATTR{idProduct}=="3002", ATTR{power/wakeup}="disabled"

      # Disable all touchpads in libinput except Valve / Steam Controller
      ACTION=="add|change", SUBSYSTEM=="input", KERNEL=="event*", ENV{ID_INPUT_TOUCHPAD}=="1", ATTRS{id/vendor}!="28de", ATTRS{idVendor}!="28de", ENV{LIBINPUT_IGNORE_DEVICE}="1" 
    '';
  };
}
