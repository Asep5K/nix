{
  flake.homeModules.cli = { pkgs, ... }: {
    home.packages = with pkgs; [
      peaclock
      ripgrep # alternatif grep
      fd # alternatif find
      playerctl # buat controll music
      yt-dlp # buat download bokep
      rustlings
      rclone
    ];
  };
}
