{ pkgs, ... }: {
  programs.gpg.enable = true;
  services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry-egui;

    enableSshSupport = true;
    enableZshIntegration = true;
  };
}
