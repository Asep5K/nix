{
  flake.homeModules.tmux = { pkgs, ... }: {
    programs.tmux = {
      enable = true;
      mouse = true;
      shortcut = "a";
      keyMode = "vi";
      terminal = "xterm-256color";
      escapeTime = 0;
      baseIndex = 1;
      focusEvents = true;
      customPaneNavigationAndResize = true;
      historyLimit = 10000;

      plugins = with pkgs.tmuxPlugins; [
        tmux-fzf
        resurrect
        {
          plugin = continuum;
          extraConfig = ''
            set -g @continuum-restore 'on'
            set -g @continuum-save-interval '15'
          '';
        }
      ];
      extraConfig = ''
        # reload config
        bind r source-file ~/.config/tmux/tmux.conf

        # Open new windows in current path
        bind N new-window -c "#{pane_current_path}"

        # Open new panes in current path
        bind | split-window -h -c "#{pane_current_path}"
        bind - split-window -v -c "#{pane_current_path}"

        # Rename current window & session
        bind W command-prompt -I "#W" { rename-window "%%" }
        bind S command-prompt -I "#S" { rename-session "%%" }

        # Close current window
        bind Q confirm-before -p "kill-window #W? (y/n)" kill-window

        # misc
        set -g set-clipboard on
        set -g terminal-overrides ",*:RGB"
        set -g renumber-windows on
      '';
    };

    catppuccin.tmux.extraConfig = ''
      set -g @catppuccin_status_background "#{@thm_surface_0}"
    '';
  };
}
# vi: nowrap
