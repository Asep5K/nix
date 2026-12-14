{
  flake.nixosModules.user-okta =
    { pkgs, ... }:
    {
      users.users.okta = {
        isNormalUser = true;
        description = "okta";
        initialPassword = "changeme";
        extraGroups = [
          "audio"
          "render"
          "video"
          "wheel"
        ];
        shell = pkgs.zsh;
      };
    };
}
