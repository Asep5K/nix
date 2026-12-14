{
  flake.homeModules.pointer-cursor = { pkgs, config, ... }: {
    home.pointerCursor = {
      enable = true;
      dotIcons.enable = false;
      name = "catppuccin-mocha-lavender-cursors";
      size = 16;
      gtk.enable = config.gtk.enable;
      hyprcursor.enable = config.wayland.windowManager.hyprland.enable or false;
      x11.enable = true;
      package = pkgs.catppuccin-cursors.mochaLavender;
    };
  };
}
