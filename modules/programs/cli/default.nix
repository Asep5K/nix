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
      chafa # Buat anuin gambar di terminal
      brightnessctl # buat atur brightness
      file # iykyk
      exiftool # iykyk
    ];
  };
}
