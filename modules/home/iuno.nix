# { self, ... }:
{
  flake.homeModules.iuno =
    {
      pkgs,
      ...
    }:
    {
      # home-manager.users.iuno.imports = with self.homeModules; [
      #   zsh
      #   cli
      # ];
      home = {
        username = "iuno"; # my bini LoL
        homeDirectory = "/home/iuno";
        packages = with pkgs; [
          wl-clipboard # clipboard juga
          eww # bar (foo bar)
          kew # Music player
          # awww # wallpaper daemon
          telegram-desktop # instant mess
          vesktop # alternarif discord
          libnotify # buat ngirim notify
          wf-recorder # Buat record layar pas nonton bokep
          ffmpeg # buat compress video bokep
          flatpak # iykyk
          swayimg # buat liat foto
          rbw
          pinentry-curses # rwb
          nitch
          #rifu
          imagemagick

          # esesha
          sshfs

          # apaaja
          #  libva-utils
          librewolf
          temurin-jre-bin
        ];
      };
      programs = {
        zoxide.enable = true;
      };
      services = {
        awww.enable = true;
        cliphist.enable = true; # clipboward
        playerctld.enable = true;
      };
    };
}
# vim: list nowrap
