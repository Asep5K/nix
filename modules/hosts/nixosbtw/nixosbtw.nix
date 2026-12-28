{
  self,
  inputs,
  ...
}:
let
  system = "x86_64-linux";
  hostName = "nixosbtw";
in
{
  flake.nixosConfigurations.${hostName} = inputs.nixpkgs.lib.nixosSystem {
    inherit system;
    specialArgs = { inherit self inputs; };
    modules = (builtins.attrValues self.nixosModules) ++ [
      (
        { pkgs, ... }:
        {
          networking = { inherit hostName; }; # Define your hostname.
          boot = {
            kernelPackages = pkgs.linuxPackages_zen;
            tmp = {
              useZram = true;
              zramSettings.compression-algorithm = "zstd";
            };

            kernel.sysctl."vm.swappiness" = 20;
            extraModprobeConfig = "blacklist b43";
            initrd.kernelModules = [ "i915" ];

            loader.grub = {
              enable = true;
              device = "/dev/sdb";
              gfxmodeBios = "1366x768";
              theme = pkgs.catppuccin-grub;
            };
          };

          hardware.graphics = {
            enable = true;
            extraPackages = with pkgs; [ intel-vaapi-driver ];
          };

          environment.sessionVariables.LIBVA_DRIVER_NAME = "i965";
        }
      )
    ];
  };
}
