{ pkgs, inputs, extraArgs ? { }, ... }:
let
  nvim = (
    inputs.nvim.lib.mkNeovim (
      {
        inherit pkgs;
      }
      // extraArgs
    )
  );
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
