{
  flake.nixosModules.neovim = {
    programs = {
      nano.enable = false;
      neovim = {
        enable = true;
        viAlias = true;
        vimAlias = true;
        defaultEditor = true;
      };
    };
  };
  flake.homeModules.nvf = { pkgs, lib, ... }: {
    programs.nvf = {
      enable = true;

      settings = {
        mnw.aliases = [ "v" ];
        vim = {
          syntaxHighlighting = true;
          treesitter.enable = true;
          extraPackages = with pkgs; [
            tree-sitter
            ripgrep
            fzf
          ];
          undoFile.enable = true;
          clipboard = {
            enable = true;
            # wl-copy cuma default; sesi X11 bisa matiin ini dan pakai
            # xclip/xsel dengan definisi prioritas normal.
            providers = {
              wl-copy.enable = lib.mkDefault true;
              xclip.enable = lib.mkDefault false;
            };
            registers = "unnamedplus";
          };
          # theme
          theme = {
            enable = true;
            name = "catppuccin";
            style = "mocha";
          };
          opts = {
            tabstop = 2;
            shiftwidth = 2;
            expandtab = true;
            list = true;
            cursorline = true;
            cursorlineopt = "screenline";
          };
        };
      };
    };
  };
}
