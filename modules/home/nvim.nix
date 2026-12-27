{
  pkgs,
  inputs,
  extraArgs ? { },
  ...
}:
let
  nvim = inputs.nvim.lib.mkNeovim {
    inherit pkgs;
    modules = [
      {
        vim.lsp.servers.nixd.settings.nixd.options = {
          nixos.expr = "(builtins.getFlake (toString ./.)).nixosConfigurations.nixos.options";
          nvf.expr = pkgs.lib.mkForce ''
            let
              flake = builtins.getFlake (toString ./.);
              nvf = flake.inputs.nvim.inputs.nvf;
            in
            (nvf.lib.neovimConfiguration {
              pkgs = nvf.inputs.nixpkgs.legacyPackages.''${builtins.currentSystem};
              modules = [];
            }).options
          '';
        };
      }
    ]
    ++ (extraArgs.modules or [ ]);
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
