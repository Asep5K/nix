{
  flake.homeModules.zsh = { pkgs, ... }: {
    programs.zsh = {
      localVariables = {
        # zsh-autosuggestion
        ZSH_AUTOSUGGEST_USE_ASYNC = "true";
        ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE = 20;
      };

      # zsh.autosuggestion
      autosuggestion = {
        enable = true;
        highlight = "fg=#7f849c,underline";
      };

      # zsh.fastSyntaxHighlighting
      fastSyntaxHighlighting.enable = true;

      # zsh.plugins
      plugins = with pkgs; [
        {
          name = "zsh-fzf-tab";
          src = "${zsh-fzf-tab}/share/fzf-tab";
          file = "fzf-tab.plugin.zsh";
        }
        {
          name = "zsh-autopair";
          src = "${zsh-autopair}/share/zsh/zsh-autopair";
          file = "autopair.zsh";
        }
      ];
    };
  };
}
