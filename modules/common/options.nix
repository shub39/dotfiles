{ lib, ... }:

let
  opt = default: description: {
    enable = lib.mkOption {
      type = lib.types.bool;
      inherit default description;
    };
  };
in
{
  options.my = {
    gaming = opt true "Steam and gaming support.";
    devTools = opt true "General development tools (Android tools, Godot, formatters, uv).";
    gameDev = opt false "Tools for Game Development";
    editor = opt true "Zed editor and the Nix language servers (nixd, nil).";
    laptop = opt false "Laptop power management and ThinkPad charge cap.";
    homeserver = opt false "Home server services (jellyfin, qbittorrent, slskd).";
    tailscale = opt false "Tailscale mesh VPN.";
    hermes = opt false "Hermes agent container (docker) with its web UI.";
    immich = opt false "Immich photo server. Mount its data disk at /var/lib/immich on the host.";
    niri = opt true "Niri compositor with the ly display manager.";
    gnome = opt false "GNOME desktop environment with GDM.";
    limitBootOptions = opt false "Limit systemd-boot to a single boot configuration (generation).";
    headless = opt false "Headless server: no virtual console or monitor output, and no GUI app runtime.";
    printing = opt false "enable printing and drivers for canon g1010 printer";
  };
}
