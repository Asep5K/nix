{
  flake.homeModules.less = {
    ## sessionVariables khussus less biar man page berwarna
    home.sessionVariables =
      let
        esc = builtins.fromJSON ''"\u001b"'';
        reset = "${esc}[0m";
        red = "${esc}[1;38;2;243;139;168m";
        green = "${esc}[1;38;2;166;227;161m";
        standout = "${esc}[1;38;2;249;226;175;48;2;49;50;68m";
      in
      {
        LESS_TERMCAP_mb = red;
        LESS_TERMCAP_md = red;
        LESS_TERMCAP_me = reset;
        LESS_TERMCAP_so = standout;
        LESS_TERMCAP_se = reset;
        LESS_TERMCAP_us = green;
        LESS_TERMCAP_ue = reset;
        GROFF_NO_SGR = 1;
      };
    programs.less = {
      options = {
        RAW-CONTROL-CHARS = true;
      };
    };
  };
}
