{
  flake.homeModules.niri-binds = { config, ... }: {
    wayland.windowManager.niri.settings.binds =
      let
        Mod = "Mod"; # Super
        terminal = if config.foot.server.enable then "footclient" else "foot"; # alacritty/kitty/ghosttty/apapun lah ter
      in
      {
        "${Mod}+Return" = {
          _props = {
            hotkey-overlay-title = "Open a Terminal";
            repeat = false;
          };
          spawn = [ terminal ];
        };

        "${Mod}+E" = {
          _props = {
            hotkey-overlay-title = "yazi";
            repeat = false;
          };
          spawn = [
            terminal
            "yazi"
          ];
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
      };
  };
}
