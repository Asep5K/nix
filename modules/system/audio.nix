{
  flake.nixosModules.audio = {
    security.rtkit.enable = true;

    services.pipewire = {
      enable = true;
      pulse.enable = true;
      # wireplumber.enable = true;  # default == lib.mkDefault true;
      extraConfig.pipewire."99-pipewire" = {
        "context.properties" = {
          "default.clock.rate" = 48000;
          "default.clock.allowed-rates" = [
            44100
            48000
            88200
            96000
          ];

          "default.clock.quantum" = 512;
          "default.clock.min-quantum" = 256;
          "default.clock.max-quantum" = 2048;

          "clock.power-of-two-quantum" = true;
          "cpu.zero.denormals" = true;
          "mem.allow-mlock" = true;
        };
      };
      extraConfig.pipewire-pulse."99-pulse" = {
        "stream.properties" = {
          "resample.quality" = 10;
        };
      };
      wireplumber.extraConfig = {
        "10-disable-bluez" = {
          "wireplumber.profiles" = {
            main = {
              "monitor.bluez" = "disabled";
              "monitor.bluez-midi" = "disabled";
            };
          };
        };
      };
    };
  };
}
