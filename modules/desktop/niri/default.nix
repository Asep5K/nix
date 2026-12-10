# Ok aku malas bikin configurasi niri disini soalnya ribet!
{
  flake.nixosModules.niri =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    {
      programs.niri = {
        enable = true;
        useNautilus = false;
      };
      environment.systemPackages = lib.mkIf config.programs.niri.enable [
        pkgs.xwayland-satellite
      ];
    };
  flake.homeModules.niri =
    {
      pkgs,
      config,
      ...
    }:
    {
      wayland.windowManager.niri = {
        enable = false;
        portalPackage = pkgs.xdg-desktop-portal-gtk;
        settings = {
          screenshot-path = "${config.xdg.userDirs.pictures}/Screenshots/%Y-%m-%d_%H-%M-%S.png";
          prefer-no-csd = { };
          hotkey-overlay.skip-at-startup = true;
          cursor =
            let
              cfg = config.home.pointerCursor;
            in
            {
              xcursor-theme = cfg.name;
              xcursor-size = cfg.size;
              hide-after-inactive-ms = 5000;
            };
        };
      };
    };
}

# vi: nowrap
