{
  programs.chromium = {
    enable = true;
    extensions = [
      # uBlock Origin Lite (Chrome Web Store)
      "ddkjiahejlhfcafbddmgiahcphecmpfh"
    ];
  };

  programs.localsend = {
    enable = true;
    openFirewall = true;
  };
}
