{
  flake.homeModules.pointer-cursor = { pkgs, ... }: {
    home.pointerCursos = {
      enable = true;
      name = "catppuccin-mocha-lavender-cursors";
      size = 64;
      gtk.enable = true;
      x11.enable = true;
      package = pkgs.catppuccin-cursors.mochaLavender;
    };
  };
}
