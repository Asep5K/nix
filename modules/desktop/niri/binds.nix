{
  flake.homeModules.niri = { config, pkgs, ... }: {
    wayland.windowManager.niri.settings.binds =
      let

        Mod = "Mod"; # Super
        terminal = if config.programs.foot.server.enable then "footclient" else "foot"; # alacritty/kitty/ghosttty/apapun lah ter

        fileManager = [
          "${terminal}"
          "yazi"
        ];

        brightnessctl = [
          "brightnessctl"
          "--class=backlight"
          "set"
        ];
        wp-vol =
          pkgs.writers.writePython3Bin "wp-vol" { doCheck = false; } ''
            import subprocess

            volume = subprocess.getoutput("wpctl get-volume @DEFAULT_AUDIO_SINK@")

            if "[MUTED]" in volume:
              text = "Muted:"
            else:
              text = "Volume:"

            volume = int(float(volume.split(sep=" ")[1]) * 100/1)

            subprocess.run(args=[
                "notify-send", "-t", "1000",
                "-a", "wp-vol",
                "-h", "string:x-canonical-private-synchronous:volume",
                "-h", f"int:value:{volume}",
                f"{text} {volume}%"
            ])
          ''
          + "/bin/wp-vol";

      in
      {
        "${Mod}+Return" = {
          _props = {
            hotkey-overlay-title = "Open a Terminal";
            repeat = false;
          };
          spawn = [ terminal ];
        };

        "Ctrl+Alt+T" = {
          _props = {
            repeat = false;
            hotkey-overlay-title = "Floating terminal";
          };
          spawn = [
            terminal
            "--app-id=footloat"
            "--title=footloat"
          ];
        };

        "${Mod}+E" = {
          _props = {
            hotkey-overlay-title = "file manager";
            repeat = false;
          };
          spawn = fileManager;
        };

        "${Mod}+D" = {
          _props = {
            hotkey-overlay-title = "application launcher";
            repeat = false;
          };
          spawn = [
            "rofi"
            "-show"
            "drun"
          ];
        };

        "Alt+Space" = {
          _props.hotkey-overlay-title = "rofi emoji";
          spawn = [
            "rofi"
            "-show"
            "emoji"
          ];
        };

        "Alt+X" = {
          _props.hotkey-overlay-title = "open clipboard manager";
          spawn-sh = "cliphist list | rofi -dmenu | cliphist decode | wl-copy";
        };

        "${Mod}+Alt+M" = {
          _props.hotkey-overlay-title = "wallpaper switcher";
          spawn = [
            "rofi"
            "-show"
            "wallpaper"
            "-theme"
            "fullscreen-preview"
          ];
        };

        "Ctrl+Shift+Escape" = {
          _props = {
            hotkey-overlay-title = "Btop";
            repeat = false;
          };
          spawn = [
            terminal
            "--title=btop"
            "--app-id=btop"
            "btop"
          ];
        };
        "${Mod}+W".toggle-window-floating = { };
        "Ctrl+Alt+Delete".quit = { };

        # NOTE: buat fokus kanan kiri;
        "${Mod}+H".focus-column-left = { };
        "${Mod}+J".focus-window-down = { };
        "${Mod}+K".focus-window-up = { };
        "${Mod}+L".focus-column-right = { };

        # NOTE: ini buat switch window ke kanan atau kiri
        "${Mod}+Ctrl+H".move-column-left = { };
        "${Mod}+Ctrl+J".move-window-down = { };
        "${Mod}+Ctrl+K".move-window-up = { };
        "${Mod}+Ctrl+L".move-column-right = { };

        # NOTE: ini buat mindah workspace atas/bawah
        "${Mod}+U".focus-workspace-down = { };
        "${Mod}+I".focus-workspace-up = { };
        "${Mod}+Ctrl+U".move-column-to-workspace-down = { };
        "${Mod}+Ctrl+I".move-column-to-workspace-up = { };

        "${Mod}+O" = {
          _props.repeat = false;
          toggle-overview = { };
        };

        # NOTE: close window
        "${Mod}+C" = {
          _props.repeat = false;
          close-window = { };
        };
        "${Mod}+Shift+H".consume-or-expel-window-left = { };
        "${Mod}+Shift+L".consume-or-expel-window-right = { };
        "F11".fullscreen-window = { };
        "${Mod}+F".maximize-column = { };
        "${Mod}+Shift+Slash".show-hotkey-overlay = { };

        # Audiokontol
        "XF86AudioPlay" = {
          _props.allow-when-locked = true;
          spawn = [
            "playerctl"
            "play-pause"
          ];
        };
        "XF86AudioStop" = {
          _props.allow-when-locked = true;
          spawn = [
            "playerctl"
            "stop"
          ];
        };
        "XF86AudioPrev" = {
          _props.allow-when-locked = true;
          spawn = [
            "playerctl"
            "previous"
          ];
        };
        "XF86AudioNext" = {
          _props.allow-when-locked = true;
          spawn = [
            "playerctl"
            "next"
          ];
        };
        # Brightness up/down
        "XF86MonBrightnessUp" = {
          _props.allow-when-locked = true;
          spawn = brightnessctl ++ [
            "+10%"
          ];
        };

        "XF86MonBrightnessDown" = {
          _props.allow-when-locked = true;
          spawn = brightnessctl ++ [
            "10%-"
          ];
        };
        # Aurdiopeler
        "XF86AudioRaiseVolume" = {
          _props.allow-when-locked = true;
          spawn-sh = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+ -l 1.0; ${wp-vol}";
        };
        "XF86AudioLowerVolume" = {
          _props.allow-when-locked = true;
          spawn-sh = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%- -l 1.0; ${wp-vol}";
        };
        "XF86AudioMute" = {
          _props.allow-when-locked = true;
          spawn-sh = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        };
        "XF86AudioMicMute" = {
          _props.allow-when-locked = true;
          spawn-sh = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        };

        # screenshoot
        "Print" = {
          _props.hotkey-overlay-title = "screenshot";
          screenshot = { };
        };
        "Ctrl+Print" = {
          _props.hotkey-overlay-title = "screenshot screen";
          screenshot-screen = { };
        };
        "Alt+Print" = {
          _props.hotkey-overlay-title = "screenshot window";
          screenshot-window = { };
        };

        # Power off monitor != sleep
        "${Mod}+Shift+P" = {
          _props.hotkey-overlay-title = "power off monitors";
          power-off-monitors = { };
        };

        "${Mod}+G" = {
          _props.hotkey-overlay-title = "grouping window";
          toggle-column-tabbed-display = { };
        };

        "${Mod}+Tab".switch-focus-between-floating-and-tiling = { };
        "${Mod}+Minus".set-column-width = "-10%";
        "${Mod}+Equal".set-column-width = "+10%";
        "${Mod}+Shift+Minus".set-window-height = "-10%";
        "${Mod}+Shift+Equal".set-window-height = "+10%";

        "${Mod}+Space".switch-layout = "next";

        "${Mod}+Shift+Space".switch-layout = "prev";

      };
  };
}
