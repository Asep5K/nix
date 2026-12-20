{
  flake.homeModules.fzf = {
    programs.fzf = {
      enable = true;
      enableZshIntegration = true;
      enableFishIntegration = true;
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
