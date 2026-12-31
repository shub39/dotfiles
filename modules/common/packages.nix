{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:

let
  inherit (pkgs.stdenv.hostPlatform) isDarwin system;
  zen-browser = inputs.zen-browser.packages.${system}.default;

  kdenliveWrapped = pkgs.symlinkJoin {
    name = "kdenlive-wrapped";
    paths = [ pkgs.kdePackages.kdenlive ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/kdenlive \
        --prefix LADSPA_PATH : "${pkgs.rnnoise-plugin}/lib/ladspa"
    '';
  };

  # duplicated in the two original files — the only true dedupe here
  both = with pkgs; [
    neovim
    fastfetch
    git
    ripgrep
  ];

  darwinExtra = with pkgs; [
    mkalias
    nixd
    nil
    uv
  ];

  linuxDesktop = with pkgs; [
    alacritty
    copyq
    nemo
    nemo-fileroller
    file-roller
    obs-studio
    networkmanager
    wl-clipboard
    brightnessctl
    playerctl
    pwvucontrol
    easyeffects
    baobab
    mpv
    gnome-system-monitor
    chromium
    zen-browser
    telegram-desktop
    blueman

    voxtype-vulkan
    wtype
    libreoffice
  ];

  # Only meaningful on a Niri/wlroots session.
  niriDesktop = with pkgs; [
    quickshell
    kdePackages.qt5compat
    vicinae
    wlsunset
    hyprpicker
    xwayland-satellite
    papers
    loupe

    # look and feel
    nwg-look
    gruvbox-dark-gtk
    gruvbox-gtk-theme
    gruvbox-plus-icons
    vimix-cursors
  ];

  # IDE stuff
  editor = with pkgs; [
    zed-editor
    nixd
    nil
    unstable.jetbrains-toolbox
    kdenliveWrapped
    libva-utils
  ];

  # advanced dev stuff
  devTools = with pkgs; [
    android-tools
    nixfmt
    uv
    unstable.android-cli
  ];

  gameDev = with pkgs; [
    godot_4
    libresprite
    blender
  ];
in
{
  environment.systemPackages =
    both
    ++ lib.optionals isDarwin darwinExtra
    ++ lib.optionals (!isDarwin) linuxDesktop
    ++ lib.optionals (!isDarwin && config.my.niri.enable) niriDesktop
    ++ lib.optionals (!isDarwin && config.my.editor.enable) editor
    ++ lib.optionals (!isDarwin && config.my.devTools.enable) devTools
    ++ lib.optionals (!isDarwin && config.my.gameDev.enable) gameDev;
}
