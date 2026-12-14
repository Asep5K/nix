{
  self,
  ...
}:
{
  flake.homeModules.budi =
    { pkgs, ... }:
    {
      imports = with self.homeModules; [
        # tampilan
        catppuccin
        gtk
        pointer-cursor
        xdg

        # shell & cli
        alacritty
        bat
        cli
        eza
        fzf
        jq
        less
        starship
        zsh
      ];

      programs.alacritty.enable = true;

      home = {
        username = "budi";
        homeDirectory = "/home/budi";
        packages = with pkgs; [
          mousepad
        ];
      };
    };
}
