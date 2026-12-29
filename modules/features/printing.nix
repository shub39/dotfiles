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
      # Share printers on the local network (e.g. for Android's Default Print Service)
      listenAddresses = [ "*:631" ];
      allowFrom = [ "all" ];
      defaultShared = true;
      browsing = true;
    };

    # Advertise shared printers over mDNS/Bonjour so Android can discover them
    services.avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
      settings.publish = {
        "disable-publishing" = false;
        "disable-user-service-publishing" = false;
        publish-addresses = true;
      };
    };

    networking.firewall.allowedTCPPorts = [ 631 ];
  };
}
