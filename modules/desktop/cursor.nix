{
  flake.homeModules.pointer-cursor = { pkgs, config, ... }: {
    home.pointerCursor = {
      enable = true;
      name = "catppuccin-mocha-lavender-cursors";
      size = 64;
      gtk.enable = config.gtk.enable;
      hyprcursor.enable = config.wayland.windowManager.hyprland.enable;
      x11.enable = true;
      package = pkgs.catppuccin-cursors.mochaLavender;
    };
  };
}
