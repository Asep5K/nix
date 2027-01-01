{
  flake.homeModules.gtk =
    { pkgs, config, ... }:
    let
      flavor = config.catppuccin.flavor;
      accent = config.catppuccin.accent;
    in
    {
      gtk = {
        enable = true;
        colorScheme = if flavor == "latte" then "light" else "dark";
        theme = {
          name = "catppuccin-${flavor}-${accent}-standard";
          package = pkgs.catppuccin-gtk.override {
            variant = flavor;
            accents = [ accent ];
            size = "standard";
          };
        };
        font = {
          name = "JetBrainsMono Nerd Font Propo";
          size = 10;
        };
      };
    };
}
# vi: nowrap
