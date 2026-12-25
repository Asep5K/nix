{ self, ... }: {
  flake.homeModules.okta =
    { pkgs, ... }:
    {
      imports = with self.homeModules; [
        foot
        yazi
        rofi
      ];

      catppuccin = {
        foot.enable = true;
      };

      programs = { };
      home = {
        username = "okta";
        homeDirectory = "/home/okta";
        packages = with pkgs; [
          kew
          librewolf
          wl-clipboard
        ];
      };
    };
}
