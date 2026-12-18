{
  config,
  lib,
  pkgs,
  ...
}:

{
  config = lib.mkIf config.my.printing.enable {
    services.printing = {
      enable = true;
      drivers = with pkgs; [
        gutenprint
        gutenprintBin
        cups-filters
      ];
    };
  };
}
