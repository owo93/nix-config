{
  lib,
  ...
}:
{
  config = {
    programs.zsh = {
      enable = true;
      enableCompletion = lib.mkDefault true;
      autosuggestion.enable = lib.mkDefault true;
      syntaxHighlighting.enable = lib.mkDefault true;
      shellAliases = lib.mapAttrs (_: lib.mkDefault) {
        ls = "lsd";
        claer = "clear";
      };
      oh-my-zsh.enable = lib.mkDefault true;
    };
  };
}
