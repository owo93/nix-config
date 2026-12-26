{
  pkgs,
  config,
  lib,
  ...
}:
let
  cfg = config.my.git;
in
{
  options.my.git.signingKey = lib.mkOption {
    type = lib.types.nullOr lib.types.str;
    default = null;
    description = "GPG key ID used to sign Git commits and tags. Signing is disabled when null.";
  };

  config = {
    programs.git = {
      enable = true;
      signing = {
        key = cfg.signingKey;
        signByDefault = cfg.signingKey != null;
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
        merge.conflictStyle = "zdiff3";
      }
      // lib.optionalAttrs (cfg.signingKey != null) {
        commit.gpgsign = true;
        tag.gpgsign = true;
      };
    };

    home.packages = with pkgs; [ delta ];
  };
}
