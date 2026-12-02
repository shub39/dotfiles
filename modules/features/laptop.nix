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
        # Try intel-media-driver first; swap to intel-vaapi-driver if browsers still fail
        intel-media-driver
        # intel-vaapi-driver
        libva-vdpau-driver
      ];
    };

    # Force the iHD driver (change to "i965" if testing intel-vaapi-driver)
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
    hardware.bluetooth.enable = true;
    hardware.bluetooth.powerOnBoot = true;
  };
}
