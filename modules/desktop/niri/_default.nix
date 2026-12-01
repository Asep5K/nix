# Prefix "_" bikin file ini di-skip import-tree, jadi nggak ikut ke-build.
# Opsi wayland.windowManager.niri belum ada di Home Manager 26.05; rename
# ke default.nix begitu opsi-nya tersedia.
{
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
          screenshot-path = "~/${config.xdg.userDirs.pictures}/Screenshots/%Y-%m-%d_%H-%M-%S.png";
          prefer-no-csd = { };
          hotkey-overlay = {
            "skip-at-startup" = true;
          };
          cursor = {
            xcursor-theme = "Future-cursors";
            xcursor-size = 60;
            hide-after-inactive-ms = 5000;
          };
        };
      };
    };
}

# vi: nowrap
