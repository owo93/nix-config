{
  pkgs,
  inputs,
  extraArgs ? { },
  ...
}:
let
  nvim = inputs.nvim.lib.mkNeovim {
    inherit pkgs;
    modules = extraArgs.modules or [ ];
  };
in
{
  home.packages = [
    nvim
    pkgs.fd
    pkgs.ripgrep
    pkgs.nixfmt
    pkgs.nixd
  ];
}
