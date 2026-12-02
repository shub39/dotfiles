{ config, ... }:

{
  boot.loader.systemd-boot = {
    enable = true;
    configurationLimit = if config.my.limitBootOptions.enable then 1 else 10;
  };

  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.timeout = 10;
}
