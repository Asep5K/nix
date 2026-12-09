{
  flake.homeModules.cava = { config, lib, ... }: {
    programs.cava = {
      enable = true;
      settings = {
        general = {
          framerate = 60;
          center_align = 1;
        };
        input = {
          method = "pipewire";
          source = "auto";
        };
        output = {
          method = "ncurses";
          channels = "stereo";
        };
        color =
          let
            c = config.theme.palette;
          in
          {
            background = "'${c.base}'";
            #foreground = "'${c.blue}'";
            gradient = 1;
            gradient_color_1 = "'${c.teal}";
            gradient_color_2 = "'${c.sky}";
            gradient_color_3 = "'${c.sapphire}";
            gradient_color_4 = "'${c.blue}";
            gradient_color_5 = "'${c.mauve}";
            gradient_color_6 = "'${c.pink}";
            gradient_color_7 = "'${c.maroon}";
            gradient_color_8 = "'${c.red}";
          };
        smoothing.monstercat = 1;
      };
    };
  };
}
