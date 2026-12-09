{
  flake.homeModules.fzf = { config, ... }: {
    programs.fzf = {
      enable = true;
      enableZshIntegration = true;
      enableFishIntegration = true;
      colors =
        let
          clr = config.theme.palette;
        in
        {
          "bg+" = clr.surface0;
          bg = clr.base;
          spinner = clr.rosewater;
          hl = clr.red;
          fg = clr.text;
          header = clr.red;
          info = clr.mauve;
          pointer = clr.rosewater;
          marker = clr.lavender;
          "fg+" = clr.text;
          prompt = clr.mauve;
          "hl+" = clr.red;
          selected-bg = clr.surface1;
          border = clr.surface0;
          label = clr.text;
        };
      defaultOptions = [
        "--prompt=' '"
        "--pointer=' '"
        "--layout=reverse"
        "--border=horizontal"
        "--height=40%"
      ];
    };
  };
}
