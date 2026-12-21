{
  flake.nixosModules.doas =
    {
      pkgs,
      lib,
      ...
    }:
    {
      security = {
        sudo.enable = lib.mkForce false;
        doas = {
          enable = lib.mkForce true;
          extraRules = [
            {
              users = [ "iuno" ];
              keepEnv = true;
              persist = true;
            }
          ];
        };
      };
      environment.systemPackages = [ pkgs.doas-sudo-shim ];
    };
}
