{
  flake.nixosModules.user-iuno = { pkgs, ... }: {
    users.users.iuno = {
      isNormalUser = true;
      description = "iuno";
      extraGroups = [
        "wheel" # doas
        "video"
        "render"
        "pipewire"
        "audio"
      ];
      shell = pkgs.zsh;
      hashedPasswordFile = "/var/lib/secrets/iuno-password";
    };
    services.displayManager.sessionPackages = [ pkgs.niri ];
  };
}
