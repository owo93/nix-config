{ pkgs, config, ... }: {
  programs.git = {
    enable = true;
    signing = {
      key = "CAC8A59844846E91";
      signByDefault = true;
    };
    lfs.enable = true;
    settings = {
      user = {
        name = "owo93";
        email = "iztyle30@gmail.com";
      };

      core = {
        pager = "delta";
        excludesFile = "${config.home.homeDirectory}/.gitignore_global";
      };

      interactive.diffFilter = "delta --color-only"; # TODO: setup delta with home-manager
      url."git@github.com:" = {
        pushInsteadOf = "https://github.com/";
        insteadOf = "https://github.com/";
      };

      init.defaultBranch = "main";
      commit.gpgsign = true;
      tag.gpgsign = true;
      merge.conflictStyle = "zdiff3";
    };
  };

  home.packages = with pkgs; [ delta ];
}
