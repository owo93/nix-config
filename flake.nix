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
    nvim.url = "git+https://codeberg.org/owo93/nvim.nix.git?ref=main";
    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
    helium-flake.url = "github:oxcl/nix-flake-helium-browser";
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

        hosts.nixos = {
          path = ./hosts/nixos/nixos;
          specialArgs = {
            extraArgs = {
              modules = [
                {
                  vim = {
                    theme = {
                      enable = true;
                      name = "solarized-osaka";
                      style = "dark";
                      transparent = false;
                    };
                    wakatime.enable = false; # NOTE: don't forget to re-enable
                  };
                }
              ];
            };
          };
        };
      };

      flake.homeConfigurations."o93@Altadir" = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.x86_64-linux;
        extraSpecialArgs = {
          inherit inputs;
          hostname = "Altadir";
          username = "o93";
          extraArgs = { };
        };
        modules = [
          {
            home = { username = "o93"; };
            nixpkgs.config.allowUnfree = true;
          }
          ./hosts/home/Altadir
          ./users/o93/home.nix
        ];
      };
    };
}
