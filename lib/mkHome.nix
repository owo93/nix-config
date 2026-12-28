{
  nixpkgs,
  home-manager,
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
home-manager.lib.homeManagerConfiguration {
  pkgs = nixpkgs.legacyPackages.${system};
  extraSpecialArgs = {
    inherit
      inputs
      hostname
      username
      extraArgs
      ;
  };

  modules = [
    {
      home = { inherit username; };
      nixpkgs.config.allowUnfree = true;
    }

    ../hosts/home/${hostname}
    ../users/${username}/home.nix
  ]
  ++ extraModules;
}
