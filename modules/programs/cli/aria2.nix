{
  flake.homeModules.aria2 = { config, ... }: {
    programs.aria2 = {
      enable = true;
      settings = {
        dir = "${config.xdg.userDirs.download}/aria2";
        max-download-limit = "100K";
        max-upload-limit = "20K";
        max-connection-per-server = 5;
        min-split-size = "8M";
        continue = true;
        always-resume = true;
        disk-cache = "32M";
        http-accept-gzip = true;
        auto-file-renaming = true;

        # save-session = "${config.xdg.stateHome}/aria2";
        save-session-interval = 60;
        max-concurrent-downloads = 5;
      };
    };
  };
}
