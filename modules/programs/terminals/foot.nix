{
  flake.homeModules.foot = {
    programs.foot = {
      enable = true;
      server.enable = true;
      settings = {
        main = {
          font =
            let
              size = "10";
              fontfeatures = "fontfeatures=calt=1:fontfeatures=cv01=1:fontfeatures=ss01=1:fontfeatures=zero=1";
            in
            "Maple Mono NF:size=${size}:${fontfeatures},JetBrainsMono Nerd Font Mono:size=${size}";
          dpi-aware = "yes";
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
