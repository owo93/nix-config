{ username }:
{ pkgs, ... }:
{
  programs.zsh.enable = true;
  users.users.${username} = {
    isNormalUser = true;
    description = username;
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
