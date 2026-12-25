{ config, pkgs, ... }:
{
  imports = [
    ./fonts.nix
    ./nvim
    ./gpg.nix
  ];
}
