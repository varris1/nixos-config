{
  flake.nixosModules.logind = {
    services.logind.settings.Login.HandlePowerKey = "suspend";
  };
}
