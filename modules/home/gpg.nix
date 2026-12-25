{ pkgs, ... }: {
  programs.gpg.enable = true;
  programs.gnupg.agent = {
    enable = true;
    pinentryPackage = pkgs.pinentry-egui;

    enableSSHSupport = true;
    enableZshIntegration = true;
  };
}
