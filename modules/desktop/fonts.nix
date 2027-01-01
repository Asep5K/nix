{
  flake.nixosModules.fonts = { pkgs, ... }: {
    fonts = {
      packages = with pkgs; [
        # font
        nerd-fonts.jetbrains-mono # JetBrainsMono
        maple-mono.NF # Maple Mono
        noto-fonts-color-emoji
        monocraft
      ];
      enableDefaultPackages = true;

      # Fontconfig
      fontconfig = {
        enable = true;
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
            "JetBrainsMono Nerd Font Mono Propo"
            "Noto Sans Mono"
            "Noto Sans Mono CJK JP"
            "DejaVu Sans Mono"
          ];
          emoji = [
            "Noto Color Emoji"
          ];
        };
      };
    };
  };
}
