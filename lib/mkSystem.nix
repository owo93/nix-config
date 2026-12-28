{
  nixpkgs,
  inputs,
  ...
}:
{
  hostname,
  users,
  system ? "x86_64-linux",
  extraModules ? [ ],
  extraArgs ? { },
}:
let
  inherit (nixpkgs) lib;
in
nixpkgs.lib.nixosSystem {
  inherit system;

  specialArgs = {
    inherit inputs hostname extraArgs;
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
        backupFileExtension = "backup";
        extraSpecialArgs = {
          inherit inputs hostname extraArgs;
        };
        users = lib.genAttrs users (username: {
          _module.args.username = username;
          imports = [ ../users/${username}/home.nix ];
        });
      };
    }

    ../hosts/nixos/${hostname}
  ]
  ++ map (username: import ../users/${username} { inherit username; }) users
  ++ extraModules;
}
