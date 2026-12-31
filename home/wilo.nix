{
  pkgs,
  config,
  inputs,
  ...
}:
{
  # import everythingg!
  imports = [
    ../modules/home/alacritty.nix
    ../modules/home/bat.nix
    ../modules/home/direnv.nix
    ../modules/home/fzf.nix
    ../modules/home/git.nix
    ../modules/home/gpg.nix
    ../modules/home/helium.nix
    ../modules/home/nvim.nix
    ../modules/home/plasma.nix
    ../modules/home/zsh.nix
  ];

  local.nvim.modules = [
    {
      vim = {
        theme = {
          enable = true;
          name = "solarized-osaka";
          style = "dark";
          transparent = false;
        };
        wakatime.enable = false;
      };
    }
  ];

  programs.git = {
    signing.key = "CAC8A59844846E91";
  };

  programs.zsh = {
    shellAliases = {
      ls = "lsd";
      ll = "ls -la";
      lg = "lazygit";
    };
    oh-my-zsh = {
      theme = "half-life";
      plugins = [
        "z"
        "git"
        "sudo"
        "gpg-agent"
      ];
    };
  };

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
    btop
    yazi
    lazygit

    wl-clipboard
    cliphist
    wl-clip-persist

    inputs.iets.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  home = {
    username = "wilo";
    homeDirectory = "/home/wilo";
    stateVersion = "26.11";
    sessionVariables = {
      EDITOR = "nvim";
      NH_OS_FLAKE = "${config.home.homeDirectory}/.config/nix-conf";
    };
  };
}
