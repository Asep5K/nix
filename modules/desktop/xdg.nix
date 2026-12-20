{
  flake.homeModules.xdg = { config, ... }: {
    xdg = {
      enable = true;
      localBinInPath = true;

      userDirs = {
        enable = true;
        # setSessionVariables = true; # The recommended way to get these values is via the xdg-user-dir command or by processing $XDG_CONFIG_HOME/user-dirs.dirs directly in your application.
        videos = "${config.home.homeDirectory}/Documents/Videos";
        music = "${config.home.homeDirectory}/Documents/Music";
        pictures = "${config.home.homeDirectory}/Documents/Pictures";
      };
    };
  };
}
