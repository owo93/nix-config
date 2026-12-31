{
  pkgs,
  config,
  inputs,
  ...
}:
{
  imports = [
    ../modules/home/bat.nix
    ../modules/home/direnv.nix
    ../modules/home/fzf.nix
    ../modules/home/git.nix
    ../modules/home/nvim.nix
  ];

  programs.git = {
    signing.key = "063E1C132547D218";
  };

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
    delta
    glow

    watchexec

    pnpm
    tack

    inputs.iets.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  home = {
    username = "o93";
    homeDirectory = "/home/o93";
    stateVersion = "26.11";
    backupFileExtension = "backup";
    sessionVariables = {
      EDITOR = "nvim";
      NH_HOME_FLAKE = "${config.home.homeDirectory}/.config/nix-conf";
    };
  };
}
