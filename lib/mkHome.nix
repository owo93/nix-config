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
}:
home-manager.lib.homeManagerConfiguration {
  pkgs = nixpkgs.legacyPackages.${system};
  extraSpecialArgs = {
    inherit inputs hostname username;
  };

  modules = [
    {
      home = { inherit username; };
    }

    ../hosts/${hostname}
    ../users/${username}/home.nix
  ]
  ++ extraModules;

}
