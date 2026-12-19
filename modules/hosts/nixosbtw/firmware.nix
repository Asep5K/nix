{
  flake.nixosModules.firmware = { pkgs, ... }: {
    hardware = {
      cpu.intel.updateMicrocode = true;
      enableRedistributableFirmware = false;
      firmwareCompression = "none"; # "zstd";
      wirelessRegulatoryDatabase = true;
      firmware = [ pkgs.firmware-acer-aspire-e1-471 ];
    };
  };
}
# vi: nowrap
