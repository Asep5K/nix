{ self, ... }:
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
        stateVersion = "26.05";
        packages = with pkgs; [
          wl-clipboard # clipboard juga
          eww # bar (foo bar)
          kew # Music player
          # awww # wallpaper daemon
          telegram-desktop # instant mess
          vesktop # alternarif discord
          brightnessctl # buat atur brightness
          libnotify # buat ngirim notify
          chafa # Buat anuin gambar di terminal
          wf-recorder # Buat record layar pas nonton bokep
          ffmpeg # buat compress video bokep
          file # iykyk
          exiftool # iykyk
          flatpak # iykyk
          swayimg # buat liat foto
          rbw
          pinentry-curses # rwb
          nitch
          #rifu
          imagemagick

          # esesha
          sshfs

          # font
          nerd-fonts.jetbrains-mono # JetBrainsMono
          maple-mono.NF # Maple Mono
          noto-fonts-color-emoji
          monocraft
          nerd-fonts.iosevka
          # apaaja
          #  libva-utils
          librewolf
          temurin-jre-bin
        ];
      };
      programs = {
        zoxide.enable = true;
      };
      fonts.fontconfig = {
        enable = true;
        hinting = "full";
        defaultFonts = {
          serif = [
            "Noto Serif"
            "Liberation Serif"
            "Noto Serif CJK JP"
          ];
          sansSerif = [
            "Noto Sans"
            "Liberation Sans"
            "Noto Sans CJK JP"
          ];
          monospace = [
            "JetBrains Mono NF"
            "Noto Sans Mono"
            "Noto Sans Mono CJK JP"
          ];
          emoji = [
            "Noto Color Emoji"
          ];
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
