{
  flake.homeModules.niri = {
    wayland.windowManager.niri.settings._children =
      let
        opacity = 0.85;
        background-effect = {
          blur = true;
          xray = false;
        };
      in
      [
        {
          window-rule = {
            inherit opacity background-effect;
            geometry-corner-radius = 5;
            clip-to-geometry = true;
            open-maximized = true;
          };
        }
        {
          window-rule._children = [
            {
              match._props.app-id = "^(vesktop|librewolf)$";
              open-maximized = true;
              open-fullscreen = false;
              opacity = 1.0;
            }
          ];
        }
        # ==========
        {
          window-rule._children = [
            {
              match._props = {
                app-id = "^btop$";
                title = "btop";
              };
              opacity = 1.0;
              open-floating = true;
              default-window-height.proportion = 0.9;
              default-column-width.proportion = 0.8;
              open-maximized = false;
              open-fullscreen = false;
            }
          ];
        }
        {
          window-rule._children = [
            {
              match._props.app-id = "^mpv$";
              opacity = 1.0;
              open-floating = true;
              default-window-height.proportion = 0.9;
              default-column-width.proportion = 0.8;
              open-maximized = false;
              open-fullscreen = false;
              variable-refresh-rate = true;
            }
          ];
        }
        {
          window-rule._children = [
            {
              match._props.app-id = "xdg-desktop-portal-gtk|footloat";
              open-floating = true;
            }
          ];
        }
        {
          window-rule._children = [
            {
              match._props.app-id = "^(io\.mrarm\.(?:mcpelauncher-ui-qt)?|mcpelauncher-client)$";
              open-fullscreen = true;
              opacity = 1.0;
            }
          ];
        }

        # Layer rule
        {
          layer-rule._children = [
            {
              inherit opacity background-effect;
              match._props.namespace = "awww-daemon";
              place-within-backdrop = true;
            }
          ];
        }
        {
          layer-rule._children = [
            {
              match._props.namespace = "notifications";
              block-out-from = "screen-capture";
            }
          ];
        }
        {
          layer-rule._children = [
            {
              inherit opacity background-effect;
              match._props.namespace = "^(rofi|bar)$";
            }
          ];
        }
      ];
  };
}
