{
  flake.nixosModules.zsh = {
    programs.zsh = {
      enable = true;
      enableGlobalCompInit = false;
    };
  };
  flake.homeModules.zsh =
    {
      pkgs,
      config,
      ...
    }:
    {
      home.shell.enableZshIntegration = true;
      programs.zsh = {
        enable = true;
        dotDir = "${config.xdg.configHome}/zsh";
        profileExtra = ''
          umask 022

          [ -r "$HOME/.profile" ] && emulate sh -c '. $HOME/.profile'

        '';
        initContent =
          let
            footIntegration = pkgs.fetchurl {
              url = "https://raw.githubusercontent.com/NixOS/nixpkgs/32bf61c51e4c5211c9bf2a00d22548639a16d81e/nixos/modules/programs/foot/zshrc";
              hash = "sha256-nF/DBE8N7wPkN4VXOljUVn9nbCyio1Wauk+9UAXmwKg=";
            };
          in
          ''
            . ${footIntegration}

            if [ -r "${config.programs.zsh.dotDir}/custom.zsh" ]; then
                source "${config.programs.zsh.dotDir}/custom.zsh"
            fi

            [ -f "$ZDOTDIR/.env" ] && . "$ZDOTDIR/.env"

            zle_highlight+=(paste:none)

            # disable sort when completing `git checkout`
            zstyle ':completion:*:git-checkout:*' sort false
            # # set descriptions format to enable group support
            zstyle ':completion:*:descriptions' format '[%d]'
            # # set list-colors to enable filename colorizing
            zstyle ':completion:*' list-colors ''${(s.:.)LS_COLORS}
            # # preview directory's content with exa when completing cd
            zstyle ':fzf-tab:complete:ls:*' fzf-preview 'eza -1 --color=always $realpath'
            zstyle ':fzf-tab:complete:eza:*' fzf-preview 'eza -1 --color=always $realpath'
            zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always $realpath'
            zstyle ':fzf-tab:complete:z:*' fzf-preview 'eza -1 --color=always $realpath'
            # switch group using `<` and `>`
            zstyle ':fzf-tab:*' switch-group '<' '>'

            # Make zsh know about hosts already accessed by SSH
            zstyle -e ':completion:*:(ssh|scp|sftp|rsh|rsync):hosts' hosts 'reply=(''${=''${''${(f)"$(cat {/etc/ssh_,~/.ssh/known_}hosts(|2)(N) /dev/null)"}%%[# ]*}//,/ })'

          '';
        envExtra = ''

        '';
        shellAliases = {
          ydl = "yt-dlp";
          btw = "echo i use nixos btw";
          nrs = "nixos-rebuild switch --sudo";
          nrb = "nixos-rebuild build --sudo";
          nrt = "nixos-rebuild test --sudo";
          nrdb = "nixos-rebuild dry-build --sudo";
          wlp = "wl-paste";
          wlc = "wl-copy";
          rm = "rm -i";
          cp = "cp -i";
          mv = "mv -i";
          mkdir = "mkdir -p";
          chx = "chmod +x";
          cpr = "cp --recursive";
          tree = "eza -T";
          ll = "eza -l";
          la = "eza -la";
          T = "eza -T";
          t = "tail -f";
          rtfm = "man";
        };
        setOptions = [
          "NOHUP"
          "AUTOCD"
          "APPEND_HISTORY"
          "INC_APPEND_HISTORY"
          "SHARE_HISTORY"
          "HIST_SAVE_BY_COPY"
          "HIST_NO_FUNCTIONS"
          "HIST_IGNORE_ALL_DUPS"
          "HIST_SAVE_NO_DUPS"
          "HIST_REDUCE_BLANKS"
          "INTERACTIVE_COMMENTS"
        ];
        sessionVariables = {
          EDITOR = "nvim";
          PS1 = " ";
        };
        localVariables = {
          HISTDUP = "erase";
          HIST_STAMPS = "mm/dd/yyyy";

          # zsh-autosuggestion
          ZSH_AUTOSUGGEST_USE_ASYNC = "true";
          ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE = 20;
        };
        history = {
          path = "${config.xdg.cacheHome}/zsh_history";
          saveNoDups = true;
          ignoreAllDups = true;
        };
        defaultKeymap = "viins";
        autosuggestion = {
          enable = true;
          highlight = "fg=#7f849c,underline";
        };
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
          {
            name = "zsh-fast-syntax-highlighting";
            src = "${zsh-fast-syntax-highlighting}/share/zsh/plugins/fast-syntax-highlighting";
            file = "fast-syntax-highlighting.plugin.zsh";
          }
        ];
      };
    };
}
# vi: nowrap
