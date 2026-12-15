{
  flake.nixosModules.zram-swap = {
    zramSwap = {
      enable = true;
      priority = 100;
      memoryPercent = 75;
      algorithm = "zstd";
    };
  };
}
