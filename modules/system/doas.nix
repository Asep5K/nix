# Dead code.
{
  flake.nixosModules.security-doas =
    {
      pkgs,
      config,
      lib,
      ...
    }:
    let
      hasDoas = config.security.doas.enable;
    in
    {
      security = {
        sudo.enable = !hasDoas;
        # sudo-rs.enable = true;
        doas = {
          enable = lib.mkDefault true;
          extraRules = [
            {
              users = [ "iuno" ];
              keepEnv = true;
              persist = true;
            }
          ];
        };
      };
      environment = lib.mkMerge [
        (lib.mkIf (!hasDoas) {
          sessionVariables.SUDO_PROMPT = "Passwd!: ";
          shellAliases.doas = "sudo";
        })
        (lib.mkIf hasDoas {
          systemPackages = with pkgs; [
            # (runCommand "doas-as-sudo" { } ''
            #   mkdir -p $out/bin
            #   ln -s /run/wrappers/bin/doas $out/bin/sudo
            # '')
            doas-sudo-shim
          ];
        })
      ];
    };
}
