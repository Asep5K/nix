{ self, ... }:
{
  flake.homeModules.base = { pkgs, ... }: {
    imports = with self.homeModules; [
      bat
      cli
      eza
      fzf
      gtk
      jq
      less
      nvf
      palette
      pointer-cursor
      starship
      xdg
      zsh
    ];

    catppuccin = {
      enable = true;
      autoEnable = false;
      accent = "lavender";

      bat.enable = true;
      eza.enable = true;
      fzf.enable = true;
      gtk.icon.enable = true;
    };

    home = {
      stateVersion = "26.05";
      preferXdgDirectories = true;
      packages = with pkgs; [
        procps-ng
        jujutsu
      ];
    };
  };
}
