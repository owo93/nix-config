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
  extraArgs ? { },
}:
nixpkgs.lib.nixosSystem {
  inherit system;

  specialArgs = {
    inherit
      inputs
      hostname
      username
      extraArgs
      ;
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
          inherit
            inputs
            hostname
            username
            extraArgs
            ;
        };
        users.${username} = ../users/${username}/home.nix;
      };
    }

    ../hosts/${hostname}
  ]
  ++ extraModules;
}
