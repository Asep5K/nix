{
  flake.homeModules.foot = { pkgs-unstable, ... }: {
    programs.foot = {
      package = pkgs-unstable.foot;
      enable = true;
      server.enable = true;
      settings = {
        main = {
          font = "Maple Mono NF:size=10:fontfeatures=calt=1:fontfeatures=cv01=1:fontfeatures=ss01=1:fontfeatures=zero=1";
          dpi-aware = "yes";
          include = [
            "${pkgs-unstable.foot.themes}/share/foot/themes/catppuccin-mocha"
          ];
        };
        mouse = {
          hide-when-typing = "yes";
          alternate-scroll-mode = "yes";
        };
        cursor = {
          style = "beam";
          blink = "yes";
          beam-thickness = 2;
        };
        key-bindings = {
          quit = "none";
          pipe-scrollback = "[wl-copy] Control+Shift+a";
          pipe-command-output = "[wl-copy] Control+Shift+g";
          color-theme-toggle = "Control+Shift+t";
        };
        url = {
          launch = "xdg-open \${url}";
          label-letters = "sadfjklewcmpgh";
          style = "dashed";
          osc8-underline = "url-mode";
          regex = ''(((https?://|mailto:|ftp://|file:|ssh:|ssh://|git://|tel:|magnet:|ipfs://|ipns://|gemini://|gopher://|news:)|www\.)([0-9a-zA-Z:/?#@!$&*+,;=.~_%^\-]+|\([]\["0-9a-zA-Z:/?#@!$&'*+,;=.~_%^\-]*\)|\[[\(\)"0-9a-zA-Z:/?#@!$&'*+,;=.~_%^\-]*\]|"[]\[\(\)0-9a-zA-Z:/?#@!$&'*+,;=.~_%^\-]*"|'[]\[\(\)0-9a-zA-Z:/?#@!$&*+,;=.~_%^\-]*')+([0-9a-zA-Z/#@$&*+=~_%^\-]|\([]\["0-9a-zA-Z:/?#@!$&'*+,;=.~_%^\-]*\)|\[[\(\)"0-9a-zA-Z:/?#@!$&'*+,;=.~_%^\-]*\]|"[]\[\(\)0-9a-zA-Z:/?#@!$&'*+,;=.~_%^\-]*"|'[]\[\(\)0-9a-zA-Z:/?#@!$&*+,;=.~_%^\-]*'))'';
        };
      };
    };
  };
}
# vi: nowrap
