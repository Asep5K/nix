{
  flake.nixosModules.user-iuno =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    {
      users.users.iuno = {
        isNormalUser = true;
        description = "iuno";
        extraGroups = [
          "wheel" # doas
          "video"
          "render"
          "pipewire"
          "audio"
        ]
        ++ lib.optionals config.networking.networkmanager.enable [
          "networkmanager"
        ];
        shell = pkgs.zsh;
        hashedPasswordFile = "/var/lib/secrets/iuno-password";
      };
    };
}
