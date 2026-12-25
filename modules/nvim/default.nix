{ pkgs, inputs, ... }:
let
  nvim = (
    inputs.nvim.lib.mkNeovim {
      inherit pkgs;
      modules = [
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
    }
  );
in
{
  environment.systemPackages = [
    nvim
    pkgs.fd
    pkgs.ripgrep
    pkgs.nixfmt
    pkgs.nixd
  ];
}
