{
  flake.homeModules.niri-inputs = {
    wayland.windowManager.niri.settings.input = {
      keyboard.xkb = {
        layout = "us";
        variant = "altgr-intl";
        options = "eurosign:e";
      };

      touchpad = {
        off = [ ];
      };

      mouse.accel-profile = "flat";

      focus-follows-mouse._props = {
        max-scroll-amount = "0%";
      };
    };
  };
}
