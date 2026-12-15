{
  flake.nixosModules.display-manager =
    {
      lib,
      pkgs,
      config,
      ...
    }:
    {
      services.displayManager = {
        ly = {
          enable = true;
          settings = {
            allow_empty_password = false;
            animation = "dur_file";
            dur_file_path = toString (
              pkgs.fetchurl {
                name = "blackhole.dur";
                url = "https://codeberg.org/fairyglade/ly-community/raw/commit/2f22cfaf7d17598c8f60f562d56e16d74b6c99ab/animations/dur/blackhole-smooth-240x67.dur";
                hash = "sha256-wo3FzPtngCsg/bRSDTYHQqKnMp4vY+Btm14vakJERBU=";
              }
            );
            vi_mode = true;
            full_color = true;
            bigclock_12_hr = true;
            session_log = ".local/state/ly-session.log";
          };
        };

        ## SDDM
        sddm = {
          enable = false;
          wayland = {
            # compositor = "kwin";
            enable = true;
          };
          theme = "${
            pkgs.catppuccin-sddm.override {
              accent = "lavender";
              flavor = "mocha";
              font = " Maple Mono NF";
              userIcon = true;
              loginBackground = true;
            }
          }/share/sddm/themes/catppuccin-mocha-lavender";
          settings = {
            Theme = {
              EnableAvatars = true;
              CursorTheme = "catppuccin-mocha-lavender-cursors";
              CursorSize = 16;
            };
          };
        };
      };
      environment.systemPackages = lib.mkIf config.services.displayManager.sddm.enable [
        pkgs.catppuccin-cursors.mochaLavender
      ];
    };
}
# vi: nowrap
