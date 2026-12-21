{
  flake.homeModules.nvf = {
    programs.nvf.settings.vim = {
      filetree.nvimTree = {
        enable = true;
        openOnSetup = false;

        setupOpts = {
          disable_netrw = true;
          filters.dotfiles = true;
          sync_root_with_cwd = true;

          update_focused_file = {
            enable = true;
            update_root = false;
          };

          view = {
            width = 30;
            preserve_window_proportions = true;
            relativenumber = true;
          };

          renderer = {
            root_folder_label = false;
            group_empty = true;
            highlight_git = true;
            indent_markers.enable = true;

            icons.glyphs = {
              default = "󰈚";
              folder = {
                default = "";
                empty = "";
                empty_open = "";
                open = "";
                symlink = "";
              };
              git.unmerged = "";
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
