{
  flake.homeModules.nvimTree = {
    programs.nvf.settings.vim = {
      filetree.nvimTree = {
        enable = true;
        openOnSetup = false;
        setupOpts = {
          disable_netrw = true;
          filters.dotfiles = true;
          view = {
            width = 30;
            preserve_window_proportions = true;
          };
          renderer = {
            root_folder_label = false;
            highlight_git = true;
            indent_markers = {
              enable = true;
            };
          };
        };
      };
      # NOTE: ini keymap buat nvimTree!
      keymaps = [
        {
          key = "<C-n>";
          mode = "n";
          action = "<cmd>NvimTreeToggle<CR>";
          desc = "nvimTree toggle window";
        }
        {
          key = "<leader>e";
          mode = "n";
          action = "<cmd>NvimTreeFocus<CR>";
          desc = "nvimtree focus window";
        }
      ];
    };
  };
}
