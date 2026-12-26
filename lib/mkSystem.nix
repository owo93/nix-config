{
  nixpkgs,
  inputs,
  ...
}:
{
  username,
  hostname,
  system ? "x86_64-linux",
  extraModules ? [ ],
}:
nixpkgs.lib.nixosSystem {
  inherit system;

  specialArgs = {
    inherit inputs hostname username;
  };

  modules = [
    {
      nixpkgs.config.allowUnfree = true;
    }

    inputs.home-manager.nixosModules.home-manager
    {
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        extraSpecialArgs = {
          inherit inputs hostname username;
        };
        users.${username} = ../users/${username}/home.nix;
      };
    }

    ../hosts/${hostname}
  ]
  ++ extraModules;
}
