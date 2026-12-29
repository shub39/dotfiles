{ pkgs, ... }:

{
  users.users.root.shell = pkgs.zsh;

  # Why Resist?
  users.users."shub39" = {
    shell = pkgs.zsh;
    isNormalUser = true;
    description = "shub39";
    extraGroups = [
      "networkmanager"
      "wheel"
      "render"
      "video"
      "kvm"
      "adbusers"
    ];
  };
}
