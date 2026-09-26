{ inputs, ... }: {
  flake.homeModules.wine-sni-bridge = {
    imports = [ "${inputs.wine-sni-bridge}/nix/module.nix" ];
    services.wine-sni-bridge.enable = true;
  };
}
