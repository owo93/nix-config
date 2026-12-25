{ pkgs, ... }:
let
  username = "wilo";
in
{
  # import everythingg!
  imports = [ ../../modules/home ];

  home.packages = with pkgs; [
    lsd
    zoxide
    btop
    yazi
    bat
    lazygit

    firefox
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
  };

  home.username = username;
  home.homeDirectory = "/home/${username}";
  home.stateVersion = "26.11";
}
