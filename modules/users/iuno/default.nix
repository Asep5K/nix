{
  self,
  ...
}:
{
  flake.homeModules.iuno =
    {
      pkgs,
      ...
    }:
    {
      imports = with self.homeModules; [
        aria2
        bat
        catppuccin
        cava
        cli
        dev
        eza
        fastfetch
        fish
        foot
        fzf
        git
        gpg
        gtk
        hypridle
        jq
        less
        mako
        mcpelauncher
        mpv
        niri
        nvf
        opencode
        pointer-cursor
        rofi
        starship
        tmux
        xdg
        yazi
        yt-dlp
        zsh
      ];

      home = {
        username = "iuno"; # my bini LoL
        homeDirectory = "/home/iuno";
        packages = with pkgs; [
          wl-clipboard # clipboard juga
          eww # bar (foo bar)
          quickshell # bar/qml shell
          kew # Music player
          # awww # wallpaper daemon
          telegram-desktop # instant mess
          vesktop # alternarif discord
          libnotify # buat ngirim notify
          wf-recorder # Buat record layar pas nonton bokep
          ffmpeg # buat compress video bokep
          swayimg # buat liat foto
          rbw
          pinentry-curses # rwb
          nitch

          imagemagick

          # esesha
          sshfs

          # apaaja
          #  libva-utils
          librewolf
          temurin-jre-bin

          momoisay
          sklauncher
          bitchord-desktop-revived
        ];
      };

      programs = {
        zoxide.enable = true;
        nix-index.enable = true;
        direnv = {
          enable = true;
          nix-direnv.enable = true;
        };
      };

      services = {
        awww.enable = true;
        cliphist.enable = true; # clipboward
        playerctld.enable = true;
      };
    };
}
# vim: list nowrap
