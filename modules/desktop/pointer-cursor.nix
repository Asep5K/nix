{
  flake.homeModules.pointer-cursor =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    let
      flavor = config.catppuccin.flavor;
      accent = config.catppuccin.accent;
    in
    {
      home.pointerCursor = {
        enable = true;
        dotIcons.enable = false;
        name = "catppuccin-${flavor}-${accent}-cursors";
        size = 16;
        gtk.enable = config.gtk.enable;
        hyprcursor.enable = config.wayland.windowManager.hyprland.enable or false;
        x11.enable = true;
        package = pkgs.catppuccin-cursors."${flavor}${lib.toSentenceCase accent}";
      };
    };
}
