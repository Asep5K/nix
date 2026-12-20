{
  flake.homeModules.cava = {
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
        smoothing.monstercat = 1;
      };
    };
  };
}
