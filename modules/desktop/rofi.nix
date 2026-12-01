# https://mynixos.com/home-manager/option/programs.rofi
{
  flake.homeModules.rofi =
    {
      pkgs,
      pkgs-unstable,
      config,
      lib,
      ...
    }:
    {
      home.packages =
        with pkgs;
        lib.mkIf config.programs.rofi.enable [
          gdk-pixbuf
          webp-pixbuf-loader
        ];
      programs.rofi = {
        enable = true;
        package = pkgs-unstable.rofi;
        plugins = [
          pkgs.rofi-emoji
        ];
        extraConfig = {
          show-icons = true;
          modes = [
            "window"
            "drun"
            "run"
            "ssh"
            "emoji"
          ];
          # lainlainnya
        };
        theme =
          let
            inherit (config.lib.formats.rasi) mkLiteral;
          in
          {
            /*
              ROUNDED THEME FOR ROFI
              Author: Newman Sanchez (https://github.com/newmanls)
            */

            "*" = {
              bg0 = mkLiteral "#1e1e2e";
              bg1 = mkLiteral "#181825";
              bg2 = mkLiteral "#b4befe";
              bg3 = mkLiteral "#45475a";
              fg0 = mkLiteral "#cdd6f4";
              fg1 = mkLiteral "#FFFFFF";
              fg2 = mkLiteral "#bac2de";
              fg3 = mkLiteral "#6c7086";

              font = "Roboto 12";
              text-color = mkLiteral "@fg0";
              background-color = mkLiteral "transparent";
              margin = mkLiteral "0px";
              padding = mkLiteral "0px";
              spacing = mkLiteral "0px";
            };

            window = {
              location = mkLiteral "north";
              y-offset = mkLiteral "calc(50% - 176px)";
              width = 480;
              border-radius = mkLiteral "24px";
              background-color = mkLiteral "@bg0";
            };

            mainbox = {
              padding = mkLiteral "12px";
            };

            inputbar = {
              background-color = mkLiteral "@bg1";
              border-color = mkLiteral "@bg3";

              border = mkLiteral "2px";
              border-radius = mkLiteral "16px";
              padding = mkLiteral "8px 16px";
              spacing = mkLiteral "8px";
              children = map mkLiteral [
                "prompt"
                "entry"
              ];
            };
            prompt = {
              text-color = mkLiteral "@fg2";
            };

            entry = {
              placeholder = "Search ";
              placeholder-color = mkLiteral "@fg3";
            };

            message = {
              margin = mkLiteral "12px 0 0";
              border-radius = mkLiteral "16px";
              border-color = mkLiteral "@bg2";
              background-color = mkLiteral "@bg2";
            };

            textbox = {
              padding = mkLiteral "8px 24px";
            };

            listview = {
              background-color = mkLiteral "transparent";
              margin = mkLiteral "12px 0 0";
              lines = 8;
              columns = 1;
              fixed-height = false;
            };

            element = {
              padding = mkLiteral "8px 16px";
              spacing = mkLiteral "8px";
              border-radius = mkLiteral "16px";
            };

            "element normal active" = {
              text-color = mkLiteral "@bg3";
            };

            "element alternate active" = {
              text-color = mkLiteral "@bg3";
            };
            "element selected normal, element selected active" = {
              background-color = mkLiteral "@bg3";
            };

            element-icon = {
              size = mkLiteral "1em";
              vertical-align = mkLiteral "0.5";
            };
            element-text = {
              text-color = mkLiteral "inherit";
            };
          };
      };
      xdg.configFile."rofi/scripts/wallpaper.sh" = {
        executable = true;
        text = ''
          #!/usr/bin/env bash
          # ~/.config/rofi/scripts/wallpaper.sh
          # run: rofi -show wallpaper -theme fullscreen-preview

          DIR="''${WALLPAPER_DIR:-$HOME/Documents/Pictures/wallpaper/images/}"

          list() {
            find -L "$DIR" -type f \( -iname '*.jpg' -o -iname '*.jpeg' \
              -o -iname '*.png' -o -iname '*.webp' -o -iname '*.gif' \) | sort
          }

          set_wall() {
            [ -f "$1" ] || return 1
            pgrep -f awww-daemon >/dev/null || {
              setsid -f awww-daemon >/dev/null 2>&1
              sleep 0.5
            }
            ln -srf "$1" "''${XDG_CONFIG_HOME:-$HOME/.config}/hypr/wallpaper/1.jpg"
            exec awww img "$1" \
              --transition-type any \
              --transition-duration 2 \
              --transition-step 50 \
              --transition-fps 60
          }

          case "$1" in
          --random)
            set_wall "$(list | shuf -n1)"
            exit 0
            ;;
          esac

          if [ -n "$ROFI_INFO" ]; then
            case "$ROFI_INFO" in
            random) set_wall "$(list | shuf -n1)" ;;
            *) set_wall "$ROFI_INFO" ;;
            esac
            exit 0
          fi

          printf '\0prompt\x1fWallpaper\n'
          printf '%s\0info\x1f%s\n' "🎲 Random" random
          list | while IFS= read -r img; do
            printf '%s\0icon\x1fthumbnail://%s\x1finfo\x1f%s\n' "$(basename "$img")" "$img" "$img"
          done
        '';
      };
    };
}
