{
  flake.nixosModules.user-okta = { pkgs, ... }: {
    users.users.okta = {
      isNormalUser = true;
      description = "okta";
      extraGroups = [
        "audio"
        "render"
        "video"
        "wheel"
      ];
      shell = pkgs.zsh;
      hashedPasswordFile = "/var/lib/secrets/okta-password";
    };
    services.displayManager.sessionPackages = [ pkgs.hyprland ];
  };
}
