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
        cava
        dev
        fastfetch
        fish
        foot
        git
        gpg
        hypridle
        mako
        mcpelauncher
        mpv
        niri
        rofi
        tmux
        yazi
        yt-dlp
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
          mdv

          # esesha
          sshfs

          # apaaja
          #  libva-utils
          librewolf
          tor-browser
          temurin-jre-bin

          momoisay
          sklauncher
          # bitchord-desktop-revived
          bitchord
        ];
      };

      catppuccin = {
        cava.enable = true;
        foot.enable = true;
        librewolf.enable = true;
        mako.enable = true;
        mpv.enable = true;
        vesktop.enable = true;
        yazi.enable = true;
        tmux.enable = true;
        opencode.enable = true;
      };

      programs = {
        zoxide.enable = true;
        nix-index.enable = true;
        opencode.enable = true;
        direnv = {
          enable = true;
          nix-direnv.enable = true;
        };
      };

      xdg.mimeApps = {
        enable = true;
        defaultApplications = {
          "video/*" = "mpv.desktop";
          "image/*" = "swayimg.desktop";
          "text/*" = "nvim.desktop";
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
