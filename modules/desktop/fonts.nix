{
  flake.nixosModules.fonts = { pkgs, ... }: {
    fonts = {
      packages = with pkgs; [
        # font
        nerd-fonts.jetbrains-mono # JetBrainsMono
        maple-mono.NF # Maple Mono
        noto-fonts-color-emoji
        monocraft
        nerd-fonts.iosevka
      ];
      enableDefaultPackages = true;

      # Fontconfig
      fontconfig = {
        enable = true;
        hinting = {
          enable = true;
          style = "full";
        };
        defaultFonts = {
          serif = [
            "Noto Serif"
            "Liberation Serif"
            "Noto Serif CJK JP"
          ];
          sansSerif = [
            "Noto Sans"
            "Liberation Sans"
            "Noto Sans CJK JP"
          ];
          monospace = [
            "JetBrains Mono NF"
            "Noto Sans Mono"
            "Noto Sans Mono CJK JP"
          ];
          emoji = [
            "Noto Color Emoji"
          ];
        };
      };
    };
  };
}
