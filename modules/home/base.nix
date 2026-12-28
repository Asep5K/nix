{
  flake.homeModules.base =
    {
      self,
      inputs,
      lib,
      pkgs,
      ...
    }:
    {
      imports = with self.homeModules; [
        gtk
        palette
        pointer-cursor
        starship
        xdg
        zsh
      ];

      catppuccin = {
        enable = true;
        autoEnable = false;
        accent = "lavender";

        bat.enable = true;
        eza.enable = true;
        fzf.enable = true;
        gtk.icon.enable = true;
      };

      programs = {
        fzf = {
          enable = true;
          defaultOptions = lib.mkDefault [
            "--prompt=' '"
            "--pointer=' '"
            "--layout=reverse"
            "--border=horizontal"
            "--height=40%"
          ];
        };
        # End of fzf

        eza = {
          enable = true;
          icons = "always";
          colors = "always";
        };
        # End of eza

        jq = {
          enable = true;
          colors = {
            null = lib.mkDefault "0;38;2;127;132;156"; # Overlay1
            false = lib.mkDefault "0;38;2;243;139;168"; # Red
            true = lib.mkDefault "0;38;2;148;226;213"; # Teal
            numbers = lib.mkDefault "0;38;2;250;179;135"; # Peach
            strings = lib.mkDefault "0;38;2;166;227;161"; # Green
            arrays = lib.mkDefault "1;38;2;205;214;244"; # Text
            objects = lib.mkDefault "1;38;2;205;214;244";
            objectKeys = lib.mkDefault "1;38;2;137;180;250"; # Blue
          };
        };
        # End of jq

        bat.enable = true;
        # End of bat

        less.options.RAW-CONTROL-CHARS = true;
        # End of less
      };

      home = {
        stateVersion = "26.05";
        preferXdgDirectories = true;
        packages = with pkgs; [
          procps-ng
          jujutsu
          peaclock
          ripgrep # alternatif grep
          fd # alternatif find
          playerctl # buat controll music
          rustlings
          rclone
          chafa # Buat anuin gambar di terminal
          brightnessctl # buat atur brightness
          file # iykyk
          exiftool # iykyk

          inputs.my-nvim.packages.${stdenv.hostPlatform.system}.nvim # editor
        ];
      };

      # NOTE: Colored man pages
      home.sessionVariables =
        let
          esc = builtins.fromJSON ''"\u001b"'';
          reset = "${esc}[0m";
          red = "${esc}[1;38;2;243;139;168m";
          green = "${esc}[1;38;2;166;227;161m";
          standout = "${esc}[1;38;2;249;226;175;48;2;49;50;68m";
        in
        {
          LESS_TERMCAP_mb = lib.mkDefault red;
          LESS_TERMCAP_md = lib.mkDefault red;
          LESS_TERMCAP_me = lib.mkDefault reset;
          LESS_TERMCAP_so = lib.mkDefault standout;
          LESS_TERMCAP_se = lib.mkDefault reset;
          LESS_TERMCAP_us = lib.mkDefault green;
          LESS_TERMCAP_ue = lib.mkDefault reset;
          GROFF_NO_SGR = 1;
        };
    };
}
