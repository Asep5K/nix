{
  flake.homeModules.yt-dlp = { config, ... }: {
    programs.yt-dlp = {
      enable = true;
      settings = {
        continue = true;

        # fmt
        format = "bestvideo[vcodec^=avc1]+bestaudio[acodec=opus]/bestvideo+bestaudio/best";
        merge-output-format = "mkv";

        paths = [
          "home:/media/hdd/media/yt-dlp"
          "temp:/tmp"
        ];

        output = "%(extractor)s/%(uploader)s/%(title)s.%(ext)s";
        no-overwrites = true;
        download-archive = "${config.xdg.configHome}/yt-dlp/archive.txt";

        #downloader
        downloader = [
          "aria2c"
          "dash,m3u8:native"
        ];
        downloader-args = "aria2c:'-c -x4 -s4 -k1M --max-tries=5 --retry-wait=3'";

        # metadata
        embed-metadata = true;
        embed-thumbnail = true;
        sub-langs = "id,en.*";
        embed-subs = true;

        # sponsbob
        sponsorblock-remove = "sponsor,selfpromo,interaction";

        # aliases
        alias =
          let
            musicOpts = "--no-embed-subs --extract-audio --audio-quality 0 --output %(extractor_key)s/%(uploader)s/%(title)s.%(ext)s --paths home:${config.xdg.userDirs.music}";
          in
          (map (res: "--${res} '--format=bv[vcodec^=avc1][height<=${res}]+ba[acodec=opus]/ba'")) [
            "360"
            "480"
            "720"
            "1080"
          ]
          ++ [
            "--opus '${musicOpts} --format ba[acodec=opus] --audio-format opus'"
            "--soundcloud '${musicOpts} --format ba'"
          ];
      };
    };
  };
}

# vi: nowrap
