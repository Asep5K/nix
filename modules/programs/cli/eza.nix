# vi: nowrap
{
  flake.homeModules.eza = { pkgs, ... }: {
    programs.eza = {
      enable = true;
      icons = "always";
      colors = "always";
      theme = { };
    };
    # Tema, biar ringkas, malas nulis manual
    xdg.configFile."eza/theme.yml".source = pkgs.fetchurl {
      url = "https://raw.githubusercontent.com/eza-community/eza-themes/562fb6d4afe0593cd072dd25b8706296eca8f4f7/themes/catppuccin-mocha.yml";
      hash = "sha256-Db7QrlhhU7rZk2IVVfGGRS5JEue6itBzoa77pmKE7EI=";
    };
  };
}
