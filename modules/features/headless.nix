{ config, lib, ... }:

{
  config = lib.mkIf config.my.headless.enable {
    # No virtual console or login prompt, and a blank screen on any attached
    # monitor.
    console.enable = false;
    boot.consoleLogLevel = 0;
    boot.kernelParams = [
      "quiet"
      "consoleblank=1"
    ];

    # No GUI app runtime.
    services.flatpak.enable = false;
  };
}
