{
  flake.homeModules.nvf = {
    programs.nvf.settings.vim = {
      languages.qml = {
        enable = true;
        format.enable = true;
        lsp.enable = true;
        treesitter.enable = true;
      };
      lsp.presets.qmlls.enable = true;
      formatter.conform-nvim.presets.qmlformat.enable = true;
    };
  };
}
