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
        audio
        fonts
        btop
        hyprlock
        security-doas
        displayManager
        niri
        home-manager
        acer-firmware
        acer-hardware
        acer-fileSystems
        zramSwap
        nix
        boot
        configuration
        networking
        systemd-resolved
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
