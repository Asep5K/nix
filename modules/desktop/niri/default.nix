{
  flake.nixosModules.niri =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    {
      programs.niri = {
        enable = true;
        useNautilus = false;
      };

      environment.systemPackages = lib.mkIf config.programs.niri.enable [
        pkgs.xwayland-satellite
      ];

      xdg.portal = lib.mkIf config.programs.niri.enable {
        enable = true;

        extraPortals = lib.mkForce [ pkgs.xdg-desktop-portal-gtk ];

        config.niri = lib.mkForce {
          default = [ "gtk" ];
          "org.freedesktop.impl.portal.Access" = "gtk";
          "org.freedesktop.impl.portal.FileChooser" = "gtk";
          "org.freedesktop.impl.portal.Notification" = "gtk";
          "org.freedesktop.impl.portal.Secret" = "gnome-keyring";
        };
      };
    };

  flake.homeModules.niri =
    {
      pkgs,
      config,
      ...
    }:
    {
      wayland.windowManager.niri = {
        enable = true;
        portalPackage = pkgs.xdg-desktop-portal-gtk;
        settings = {

          environment = {
            OZONE_PLATFORM = "wayland";
            NIXOS_OZONE_WL = "1";
            QT_QPA_PLATFORM = "wayland;xcb";
            QT_QPA_PLATFORMTHEME = "gtk3";
            QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
            MOZ_ENABLE_WAYLAND = "1";
          };

          cursor =
            let
              cfg = config.home.pointerCursor;
            in
            {
              xcursor-theme = cfg.name;
              xcursor-size = cfg.size;
              hide-after-inactive-ms = 5000;
            };

          hotkey-overlay = {
            skip-at-startup = true;
          };
          prefer-no-csd = { };
          screenshot-path = "${config.xdg.userDirs.pictures}/Screenshots/%Y-%m-%d_%H-%M-%S.png";

          # input
          input = {

            keyboard.xkb = {
              options = "compose:ralt,caps:escape_shifted_capslock,grp:win_space_toggle";
              layout = "us,ru(phonetic)";
            };

            mouse = {
              # natural-scroll = { };
              accel-profile = "flat";
              accel-speed = 0.7;
            };

            focus-follows-mouse = { };

          };

          overview.workspace-shadow.off = { };

          # layout
          layout =
            let
              color = config.theme.palette;
            in
            {

              gaps = 2;
              background-color = "transparent";
              center-focused-column = "on-overflow";
              always-center-single-column = { };

              preset-column-widths._children = [
                { proportion = 0.33333; }
                { proportion = 0.5; }
                { proportion = 0.66667; }
              ];

              default-column-width = {
                proportion = 0.5;
              };

              focus-ring.off = { };
              shadow.off = { };

              border = {
                width = 3;
                active-color = color.mauve;
                urgent-color = color.red;
                inactive-color = color.overlay0;
              };
              tab-indicator = {
                hide-when-single-tab = { };
                position = "left";
                place-within-column = true;
                width = 5;
              };
            };

          # blurrr
          blur = {
            passes = 3;
            offset = 3;
            noise = 0.015;
            saturation = 1;
          };
          # include<stdio.h>
          include = {
            _props.optional = true;
            _args = [ "./custom.kdl" ];
          };
        };
      };
    };
}

# vi: nowrap
