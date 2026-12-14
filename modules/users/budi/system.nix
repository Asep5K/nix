{
  flake.nixosModules.user-budi =
    { pkgs, ... }:
    {
      users.users.budi = {
        isNormalUser = true;
        description = "budi";
        initialPassword = "changeme";
        extraGroups = [
          "audio"
          "render"
          "video"
        ];
        shell = pkgs.zsh;
      };
    };
}
