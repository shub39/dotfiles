{
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos
  ];

  networking.hostName = "rher";
  
  my = {
    gameDev.enable = true;
  };

  system.stateVersion = "26.05";
}
