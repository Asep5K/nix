{
  flake.homeModules.gtk =
    { pkgs, config, ... }:
    let
      f = config.theme.flavor;
    in
    {
      gtk = {
        enable = true;
        colorScheme = "dark"; # or "light";
        theme = {
          name = "catppuccin-mocha-lavender-standard";
          package = pkgs.catppuccin-gtk.override {
            variant = f;
            accents = [ "lavender" ];
            size = "standard";
          };
        };
        iconTheme = {
          name = "Papirus-Dark";
          package = pkgs.catppuccin-papirus-folders.override {
            flavor = f;
            accent = "lavender";
          };
        };
        font = {
          name = "Iosevka Nerd Font";
          size = 10;
          package = pkgs.nerd-fonts.iosevka;
        };
        # cursorTheme = {
        #   name = "catppuccin-mocha-lavender-cursors";
        #   package = pkgs.catppuccin-cursors.mochaLavender;
        #   size = 16;
        # };
      };
    };
}
# vi: nowrap
