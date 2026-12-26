{
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;

    defaultOptions = [
      "--preview '[[ -f {} ]] && bat --color=always --paging=never -p {}'"
      "--preview-window right:60%"
    ];
  };
}
