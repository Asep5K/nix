{
  self,
  ...
}:
{
  flake.homeModules.okta =
    { pkgs, ... }:
    {
      imports = with self.homeModules; [
        alacritty
      ];

      catppuccin.alacritty.enable = true;

      programs = {
        alacritty.enable = true;

        nvf.settings.vim.clipboard.providers = {
          wl-copy.enable = false;
          xclip.enable = true;
        };
      };

      home = {
        username = "okta";
        homeDirectory = "/home/okta";
        packages = with pkgs; [ kew ];
      };
    };
}
