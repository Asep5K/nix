{
  flake.nixosModules.configuration =
    {
      pkgs,
      ...
    }:
    {
      users.mutableUsers = false;
      time.timeZone = "Asia/Jakarta";

      environment.systemPackages = with pkgs; [
        wget
        git # lol
      ];

      system.stateVersion = "26.05"; # Did you read the comment?
    };
}
