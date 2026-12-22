{
  programs.chromium = {
    enable = true;
    extensions = [
      # uBlock Origin Lite
      "ddkjiahejlhfcafbddmgiahcphecmpfh"
      # Unhook
      "khncfooichmfjbepaaaebmommgaepoid"
    ];
  };

  programs.localsend = {
    enable = true;
    openFirewall = true;
  };
}
