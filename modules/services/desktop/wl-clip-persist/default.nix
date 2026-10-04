{
  flake.homeModules.wl-clip-persist = {
    services.wl-clip-persist = {
      enable = true;
      clipboardType = "regular";
    };
  };
}
