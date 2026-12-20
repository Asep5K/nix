{
  flake.homeModules.yazi =
    {
      pkgs,
      lib,
      ...
    }:
    {
      programs.yazi = {
        enable = true;
        extraPackages = with pkgs; [
          _7zz
          exiftool
          fd
          ripgrep
          file
          git
          jq
          resvg
          zoxide
          ffmpeg
          wl-clipboard
        ];
        plugins = {
          chmod.package = pkgs.yaziPlugins.chmod;
          git = {
            package = pkgs.yaziPlugins.git;
            setup = true;
            settings.order = 1500;
          };
          full-border = {
            package = pkgs.yaziPlugins.full-border;
            setup = true;
            settings.set = "rounded";
          };
          mime-ext = {
            package = pkgs.yaziPlugins.mime-ext;
            setup = true;
            settings.fallback_file1 = lib.generators.mkLuaInline ''require("mime-ext.local"):setup({fallback_file1 = true})'';
          };
          exifaudio = {
            package = pkgs.fetchFromGitHub {
              owner = "Sonico98";
              repo = "exifaudio.yazi";
              rev = "4506f9d5032e714c0689be09d566dd877b9d464e";
              hash = "sha256-RWCqWBpbmU3sh/A+LBJPXL/AY292blKb/zZXGvIA5/o=";
            };
          };
        };
        initLua = "";
        keymap = {
          mgr.prepend_keymap = [
            {
              run = "cd /";
              on = [
                "g"
                "r"
              ];
              desc = "Go to /";
            }
            {
              run = "cd /mnt";
              on = [
                "g"
                "m"
              ];
              desc = "Go to /mnt";
            }
            {
              run = "cd ~/.local";
              on = [
                "g"
                "l"
              ];
              desc = "Go to ~/.local";
            }
            {
              run = "plugin chmod";
              on = [
                "c"
                "m"
              ];
              desc = "Chmod on selected files";
            }
            {
              run = "cd /tmp";
              on = [
                "g"
                "T"
              ];
              desc = "Go to /tmp";
            }
          ];
        };
        # End of keymap
        settings = {
          plugin = {
            prepend_fetchers = [
              {
                url = "*";
                group = "git";
                run = "git";
              }
              {
                url = "local://*";
                run = "mime-ext.local";
                prio = "high";
                group = "mime";
              }
              {
                url = "remote://*";
                run = "mime-ext.remote";
                prio = "high";
                group = "mime";
              }
            ];
            # End of prepend_fetchers
            prepend_previewers = [
              {
                mime = "audio/*";
                run = "exifaudio";
              }
            ];
            # End of prepend_previewers
          };
        };
        # End of settings.yazi
      };
    };
}
# vi: nowrap
