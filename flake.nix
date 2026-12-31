{
  description = "My NixOS Configuration";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-26.11/nixexprs.tar.zst";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    easy-hosts.url = "github:tgirlcloud/easy-hosts";
    nvim.url = "git+ssh://git@codeberg.org/owo93/nvim.nix.git";
    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
    helium-flake.url = "github:oxcl/nix-flake-helium-browser";
    iets.url = "github:numtide/iets";
  };

  outputs =
    inputs@{
      flake-parts,
      nixpkgs,
      home-manager,
      ...
    }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        inputs.easy-hosts.flakeModule
        home-manager.flakeModules.home-manager
      ];

      systems = [ "x86_64-linux" ];

      easy-hosts = {
        # allow unfree nixpkgs & home-manager only on nixos hosts
        perClass = class: {
          modules = nixpkgs.lib.optionals (class == "nixos") [
            {
              nixpkgs.config.allowUnfree = true;
            }
            inputs.home-manager.nixosModules.home-manager
          ];
        };

        hosts.nixos.path = ./hosts/nixos;
      };

      flake.homeConfigurations."o93@Altadir" = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.x86_64-linux;
        extraSpecialArgs = {
          inherit inputs;
        };
        modules = [
          {
            nixpkgs.config.allowUnfree = true;
          }
          ./home/o93.nix
        ];
      };
    };
}
