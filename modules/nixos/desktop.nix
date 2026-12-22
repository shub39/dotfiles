{
  config,
  lib,
  pkgs,
  ...
}:

{
  config = lib.mkMerge [
    {
      services.xserver.xkb = {
        layout = "us";
        variant = "";
      };

      security.polkit.enable = true;
      services.gnome.gnome-keyring.enable = true;
      qt.enable = true;
    }

    (lib.mkIf config.my.niri.enable {
      programs.niri.enable = true;

      environment.sessionVariables = {
        NIRI_CONFIG = "${config.users.users.shub39.home}/.config/dotfiles/niri/config.kdl";
      };

      services.displayManager.ly = {
        enable = true;
        settings = {
          animate = true;
          animation = "doom";
        };
      };

      xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
      xdg.portal.config.common.default = "gtk";
      services.gvfs.enable = true;

      services.earlyoom = {
        enable = true;
        freeMemThreshold = 10;
        enableNotifications = true;
      };

      services.avahi = {
        enable = true;
        nssmdns4 = true;
        openFirewall = true;
      };
    })

    (lib.mkIf config.my.gnome.enable {
      services.displayManager.gdm.enable = true;
      services.desktopManager.gnome.enable = true;
    })
  ];
}
