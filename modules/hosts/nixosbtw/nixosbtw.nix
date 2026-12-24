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
    modules = [
      self.nixosModules.nixosbtw
      {
        networking.hostName = hostName; # Define your hostname.
      }
    ];
  };

  flake.nixosModules.${hostName} =
    { pkgs, ... }:
    {
      imports = with self.nixosModules; [
        audio
        btop
        configuration
        display-manager
        doas
        filesystems
        firmware
        fonts
        hardware
        home-manager
        neovim
        networking
        nh
        niri
        nix
        user-iuno
        user-okta
        zram-swap
        zsh
      ];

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
    };
}
