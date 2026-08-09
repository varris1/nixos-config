{
  flake.nixosModules.printing_scanning = { pkgs, ... }: {
    services.printing.enable = true;

    hardware.sane = {
      enable = true;
      extraBackends = [ pkgs.sane-airscan ];
    };
  };
}
