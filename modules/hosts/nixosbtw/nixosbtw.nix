{
  self,
  inputs,
  ...
}:
let
  system = "x86_64-linux";
in
{
  flake.nixosConfigurations.nixosbtw = inputs.nixpkgs.lib.nixosSystem {
    inherit system;
    modules = [
      self.nixosModules.nixosbtw
      {
        networking.hostName = "nixosbtw"; # Define your hostname.
      }
    ];
  };

  flake.nixosModules.nixosbtw =
    { pkgs, ... }:
    {
      imports = with self.nixosModules; [
        acer-fileSystems
        acer-firmware
        acer-hardware
        audio
        boot
        btop
        configuration
        displayManager
        fonts
        home-manager
        neovim
        networking
        niri
        nix
        security-doas
        user-iuno
        user-okta
        zramSwap
        zsh
      ];

      services.flatpak.enable = true;

      boot = {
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
