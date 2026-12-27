{
  config,
  lib,
  ...
}:
{
  programs.git = {
    enable = true;
    lfs.enable = lib.mkDefault true;
    signing = {
      signByDefault = lib.mkDefault (config.programs.git.signing.key != null);
    };

    includes = [
      { path = "${config.programs.delta.package.src}/themes.gitconfig"; }
    ];

    settings = lib.mapAttrsRecursive (_: lib.mkDefault) {
      user = {
        name = lib.mkDefault "owo93";
        email = lib.mkDefault "iztyle30@gmail.com";
      };

      core = {
        excludesFile = "${config.home.homeDirectory}/.gitignore_global";
      };

      url."git@github.com:" = {
        pushInsteadOf = "https://github.com/";
        insteadOf = "https://github.com/";
      };

      url."git@codeberg.org:" = {
        pushInsteadOf = "https://codeberg.org/";
        insteadOf = "https://codeberg.org/";
      };

      alias = {
        logg = "log --graph --abbrev-commit --decorate --format=format:'%C(bold blue)%h%C(reset) - %C(bold green)(%ar)%C(reset) %C(white)%s%C(reset) %C(dim white)- %an%C(reset)%C(auto)%d%C(reset)'";
        undo = "reset --soft HEAD~1";
        b = "!git for-each-ref --sort='-authordate' --format='%(authordate)%09%(objectname:short)%09%(refname)' refs/heads | sed -e 's-refs/heads/--'";
      };

      init.defaultBranch = "main";
      merge.conflictStyle = "zdiff3";
    };
  };

  programs.lazygit = {
    enable = true;
    settings = {
      git.diffRenderers = [
        { command = "delta --dark --paging=never"; }
      ];
    };
  };

  programs.delta = {
    enable = lib.mkDefault true;
    enableGitIntegration = lib.mkDefault true;
    options = {
      navigate = true;
      features = "mellow-barbet";
    };
  };
}
