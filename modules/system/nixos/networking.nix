{ hostname, ... }: {
  networking = {
    hostName = "${hostname}";
    networkmanager.enable = true;
  };
  programs.nm-applet.enable = true;
}
