{
  imports = [
    ./environment.nix
    ../features/gaming.nix
    ../features/laptop.nix
    ../features/homeserver.nix
    ../features/tailscale.nix
    ../features/headless.nix
    ../features/hermes.nix
    ../features/immich.nix
    ../features/printing.nix
    ../common/packages.nix
    ./packages.nix
  ];
}
