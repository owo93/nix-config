{
  pkgs,
  username,
  config,
  ...
}:
{
  imports = [
    ../../modules/home/bat.nix
    ../../modules/home/direnv.nix
    ../../modules/home/fzf.nix
    ../../modules/home/nvim.nix
  ];

  programs.nh = {
    enable = true;
    clean = {
      enable = true;
      extraArgs = "--keep 3 --keep-since 1d";
    };
    flake = "${config.home.homeDirectory}/.config/nix-conf";
  };

  home.packages = with pkgs; [
    btop
    lazygit
    lsd
    yazi
    ripgrep
    glow
    zoxide

    watchexec

    pnpm
    tack
  ];

  home = {
    username = username;
    homeDirectory = "/home/${username}";
    stateVersion = "26.11";
    sessionVariables = {
      EDITOR = "nvim";
      NH_HOME_FLAKE = "${config.home.homeDirectory}/.config/nix-conf";
    };
  };
}
