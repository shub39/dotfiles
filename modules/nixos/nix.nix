{ config, lib, pkgs, ... }:
{
  nix.gc = {
    automatic = true;
    dates = "daily";
  };

  system.autoUpgrade = {
    enable = true;
    flake = "/home/shub39/.config/dotfiles";
    upgrade = false;
    dates = "weekly";
  };

  # needed for jetbrain's IDE's and other programs
  programs.nix-ld = lib.mkIf config.my.editor.enable {
    enable = true;
    libraries = with pkgs; [
      # Android Emulator Requirements
      libpulseaudio
      libpng
      nspr
      nss
      libdrm
      libxcb
      libxkbfile
      libbsd
      xcbutilcursor
      xcbutilimage
      xcbutilkeysyms
      xcbutilrenderutil
      xcbutilwm
      libSM
      libICE
      
      stdenv.cc.cc
      zlib
      fuse3
      icu
      openssl
      curl
      expat
      libGL
      libxkbcommon
      wayland
      freetype
      fontconfig
      alsa-lib
      glib
      gtk3
      dbus
      libX11
      libXext
      libXi
      libXrender
      libXtst
    ];
  };
}
