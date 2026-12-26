{
  pkgs,
  username,
  ...
}:
{
  imports = [
    ../../direnv.nix
    ../../fzf.nix
    ../../modules/home/direnv.nix
    ../../modules/home/fzf.nix
    ../../nvim.nix
  ];

  programs.nh = {
    enable = true;
    clean = {
      enable = true;
      extraArgs = "--keep 5 --keep-since 3d";
    };
  };

  home.packages = with pkgs; [
    bat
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
      NH_OS_FLAKE = "/home/${username}/.config/nix-conf";
    };
  };
}
