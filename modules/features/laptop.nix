{ config, lib, pkgs, ... }:

{
  config = lib.mkIf config.my.laptop.enable {
    hardware.enableRedistributableFirmware = true;

    # Laptop power management.
    services.power-profiles-daemon.enable = true;
    services.upower.enable = true;
    services.thermald.enable = true;
    zramSwap.enable = true;

    hardware.graphics = {
      enable = true;
      extraPackages = with pkgs; [
        intel-media-driver
        libva-vdpau-driver
      ];
    };

    environment.sessionVariables = {
      LIBVA_DRIVER_NAME = "iHD";
    };

    # Cap charging at 80% to extend battery life. ThinkPad firmware exposes the
    # limit via charge_control_end_threshold; the udev rule re-applies it on
    # boot, resume and battery re-detection.
    services.udev.extraRules = ''
      ACTION=="add|change", SUBSYSTEM=="power_supply", KERNEL=="BAT*", TEST=="charge_control_end_threshold", ATTR{charge_control_end_threshold}="80"
    '';

    # Bluetooth.
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings = {
        General = {
          ControllerMode = "dual";
          FastConnectable = true;
          Experimental = true;
        };
        Policy = {
          AutoEnable = true;
        };
      };
    };
  };
}
