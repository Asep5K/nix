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

        # editor
        nvf
      ];

      programs = {
        alacritty.enable = true;

        # Xfce itu X11: clipboard lewat xclip, wl-copy cuma buat Wayland.
        # Base nvf pakai lib.mkDefault, jadi definisi di sini menang.
        nvf.settings.vim.clipboard.providers = {
          wl-copy.enable = false;
          xclip.enable = true;
        };
      };

      home = {
        username = "budi";
        homeDirectory = "/home/budi";
        packages = with pkgs; [
          mousepad
        ];
      };
    };
}
