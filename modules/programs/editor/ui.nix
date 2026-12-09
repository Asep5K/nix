{
  flake.homeModules.nvf-ui = {
    # NOTE: Test NOTE
    # BUG: Test BUG
    # HACK: Test HACK
    programs.nvf.settings = {
      vim = {
        notes.todo-comments.enable = true;
        statusline.lualine.enable = true;
        binds.whichKey.enable = true;
        utility.yazi-nvim.enable = true;
        git.gitsigns.enable = true;
        ui.colorizer.enable = true;
      };
      vim.visuals = {
        indent-blankline.enable = true;
        nvim-web-devicons.enable = true;
        highlight-undo.enable = true;
      };

      vim.tabline.nvimBufferline = {
        enable = true;
        mappings = {
          cycleNext = "<tab>";
          cyclePrevious = "<S-tab>";
          closeCurrent = "<leader>bx";
        };
      };
    };
  };
}
