{
  flake.nixosModules.polkit = {
    security.polkit = {
      enable = true;
      enablePkexecWrapper = true;
      extraConfig = ''
        polkit.addRule(function(action, subject) {
           if (action.id == "org.noctalia.greeter.apply-appearance" &&
               subject.isInGroup("wheel")) {
             return polkit.Result.YES;
           }
         });
      '';
    };
  };
}
