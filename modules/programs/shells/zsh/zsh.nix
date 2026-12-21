{
  flake.nixosModules.zsh = {
    programs.zsh = {
      enable = true;
      enableGlobalCompInit = false;
    };
  };

  flake.homeModules.zsh =
    { config, ... }:
    let
      cfg = config.programs.zsh;
      xdgcfg = config.xdg;
    in
    {
      home.shell.enableZshIntegration = true;
      programs.zsh = {
        enable = true;

        dotDir = "${xdgcfg.configHome}/zsh";

        localVariables = {
          HISTDUP = "erase";
          HIST_STAMPS = "mm/dd/yyyy";
          ZCOMPDUMP = "${xdgcfg.cacheHome}/zcompdump";
        };

        completionInit = ''
          autoload -Uz compinit
          if () {
            setopt localoptions extendedglob
            local -a matches=( ''${ZCOMPDUMP}(#qN.mh-6) )
            (( $#matches ))
          }; then
            compinit -C -d "$ZCOMPDUMP"
          else
            compinit -d "$ZCOMPDUMP" && touch "$ZCOMPDUMP"
          fi
        '';

        profileExtra = ''
          umask 022

          [ -r "$HOME/.profile" ] && emulate sh -c '. $HOME/.profile'

        '';

        initContent = ''
          if [ -r "${cfg.dotDir}/custom.zsh" ]; then
              source "${cfg.dotDir}/custom.zsh"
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

        shellAliases = {
          ydl = "yt-dlp";
          btw = "echo i use nixos btw";
          nrs = "nh os switch";
          nrb = "nh os build";
          nrt = "nh os test";
          nrdb = "nh os dry-activate";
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

        history = {
          path = "${xdgcfg.cacheHome}/zsh_history";
          saveNoDups = true;
          ignoreAllDups = true;
        };

        defaultKeymap = "viins";
      };
    };
}
# vi: nowrap
