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

    firefox
  ];

  home.username = username;
  home.homeDirectory = "/home/${username}";
  home.stateVersion = "26.11";
}
