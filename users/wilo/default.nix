{ pkgs, ... }:
{
  programs.zsh.enable = true;
  users.users.wilo = {
    isNormalUser = true;
    description = "wilo";
    shell = pkgs.zsh;
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages = with pkgs; [
      git
      gnupg
      pinentry-egui
    ];
  };
}
