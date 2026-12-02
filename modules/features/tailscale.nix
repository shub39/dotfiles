{ config, lib, pkgs, ... }:

{
  config = lib.mkIf config.my.tailscale.enable {
    services.tailscale = {
      package = pkgs.unstable.tailscale;
      enable = true;
      useRoutingFeatures = "client";
    };

    networking.firewall.trustedInterfaces = [ "tailscale0" ];
  };
}
