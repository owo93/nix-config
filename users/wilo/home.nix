{
  pkgs,
  config,
  username,
  ...
}:
{
  # import everythingg!
  imports = [ ../../modules/home ];

  programs.nh = {
    enable = true;
    clean = {
      enable = true;
      extraArgs = "--keep 5 --keep-since 3d";
    };
    flake = "${config.home.homeDirectory}/.config/nix-conf";
  };

  home.packages = with pkgs; [
    lsd
    zoxide
    btop
    yazi
    bat
    lazygit

    wl-clipboard
    cliphist
    wl-clip-persist
  ];

  home = {
    username = username;
    homeDirectory = "/home/${username}";
    stateVersion = "26.11";
    sessionVariables = {
      EDITOR = "nvim";
      NH_OS_FLAKE = "${config.home.homeDirectory}/.config/nix-conf";
    };
  };
}
