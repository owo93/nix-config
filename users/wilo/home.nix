{
  pkgs,
  config,
  username,
  ...
}:
{
  # import everythingg!
  imports = [
    ../../modules/home/alacritty.nix
    ../../modules/home/bat.nix
    ../../modules/home/direnv.nix
    ../../modules/home/fzf.nix
    ../../modules/home/git.nix
    ../../modules/home/gpg.nix
    ../../modules/home/helium.nix
    ../../modules/home/nvim.nix
    ../../modules/home/plasma.nix
    ../../modules/home/zsh.nix
  ];

  my.git.signingKey = "CAC8A59844846E91";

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
