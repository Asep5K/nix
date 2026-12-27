{
  flake.nixosModules.configuration =
    {
      lib,
      pkgs,
      ...
    }:
    {
      users.mutableUsers = false;
      time.timeZone = "Asia/Jakarta";

      # NOTE: service desktop system-level (sebelumnya ikut programs.niri.enable)
      security.polkit.enable = true;
      services.gnome.gnome-keyring.enable = true;

      # NOTE: aku ga suka nano, jadi editor default ku ganti jadi neovim
      programs = {
        nano.enable = lib.mkForce false;
        neovim = {
          enable = lib.mkForce true;
          viAlias = true;
          vimAlias = true;
          defaultEditor = true;
        };
        fuse.enable = true;
      };

      environment.systemPackages = with pkgs; [
        wget
        git # lol
      ];

      zramSwap = {
        enable = true;
        priority = 100;
        memoryPercent = 75;
        algorithm = "zstd";
      };
      system.stateVersion = "26.05"; # Did you read the comment?
    };
}
