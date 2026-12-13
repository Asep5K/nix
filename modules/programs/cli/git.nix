{
  flake.homeModules.git =
    { config, ... }:
    let
      c = config.theme.palette;
    in
    {
      programs.git = {
        enable = true;
        settings = {
          user = {
            name = "Asep5K";
            email = "Asep5K@proton.me";
            signingKey = "5ABD855D031E0957";
          };
          url = {
            "ssh://git@codeberg.org/".insteadOf = "https://codeberg.org/";
            "ssh://git@github.com/".insteadOf = "https://github.com/";
            "git@ghasep:Asep5K/".insteadOf = [
              "https://github.com/Asep5K/"
              "git@github.com:Asep5K/"
            ];
          };
          core = {
            excludesFile = "~/.config/git/.gitignore";
          };
          init.defaultBranch = "main";
          commit.gpgSign = true;
          tag.gpgSign = true;
          alias = {
            br = "branch";
            st = "status";
            ci = "commit";
            swc = "switch";
            cim = "commit -m";
            hide = "!git update-index --skip-worktree";
            unhide = "!git update-index --no-skip-worktree";
            lsf = "ls-files";
            lsr = "ls-remote";
            who = "shortlog -sn --no-merges";
            undo = "reset --soft HEAD~1";
            unstage = "unstage = reset HEAD --";
            lg = "log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit";
            pff = "push --force-with-lease";
          };
          color = {
            ui = "auto";
          };
          "color \"branch\"" = {
            current = "${c.peach} bold";
            local = "${c.sky}";
            remote = "${c.red} bold";
          };
          "color \"status\"" = {
            added = "${c.teal} bold";
            changed = "${c.sapphire} bold";
            untracked = "${c.maroon} bold";
          };
        };
        includes = [
          { path = "~/.config/git/.gitconfig"; }
        ];
      };
    };
}
