{
  description = "My NixOS Configuration";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-26.11/nixexprs.tar.zst";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nvim.url = "git+https://codeberg.org/owo93/nvim.nix.git?ref=main";
    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
    helium-flake.url = "github:oxcl/nix-flake-helium-browser";
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    let
      mkSystem = import ./lib/mkSystem.nix {
        inherit nixpkgs inputs;
      };

      mkHome = import ./lib/mkHome.nix {
        inherit nixpkgs home-manager inputs;
      };
    in
    {
      nixosConfigurations."nixos" = mkSystem {
        users = [ "wilo" ];
        hostname = "nixos";
        system = "x86_64-linux";
        extraArgs.modules = [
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

      homeConfigurations."o93@Altadir" = mkHome {
        hostname = "Altadir";
        username = "o93";
        system = "x86_64-linux";
      };
    };
}
