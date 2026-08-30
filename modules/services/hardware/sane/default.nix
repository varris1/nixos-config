{
  flake.nixosModules.sane = { pkgs, ... }: {
    hardware.sane = {
      enable = true;
      extraBackends = [ pkgs.sane-airscan ];
    };
  };
}
