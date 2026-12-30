{
  pkgs,
  inputs,
  config,
  lib,
  ...
}:
let
  cfg = config.local.nvim;
in
{
  options.local.nvim.modules = lib.mkOption {
    type = lib.types.listOf lib.types.deferredModule;
    default = [ ];
    description = "Extra modules to add to neovim nvf modules";
  };

  config.home.packages = [
    (inputs.nvim.lib.mkNeovim {
      inherit pkgs;
      modules = [
        # {
        #   vim.lsp.servers.nixd.settings.nixd.options = {
        #     nvf.expr =
        #       pkgs.lib.mkForce
        #         # nix
        #         ''
        #           let
        #             flake = builtins.getFlake (toString ./.);
        #             nvf = flake.inputs.nvim.inputs.nvf;
        #           in
        #           (nvf.lib.neovimConfiguration {
        #             pkgs = nvf.inputs.nixpkgs.legacyPackages.''${builtins.currentSystem};
        #             modules = [];
        #           }).options
        #         '';
        #   };
        # }
      ]
      ++ cfg.modules;
    })
    pkgs.fd
    pkgs.ripgrep
    pkgs.nixfmt
    pkgs.nixd
  ];
}
