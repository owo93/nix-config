{
  inputs,
  extraArgs ? { },
  pkgs,
  ...
}:
{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
    ../../../modules/system/shared
    ../../../modules/system/nixos/desktop.nix
    ../../../modules/system/nixos/audio.nix
    ../../../modules/system/nixos/networking.nix
    ../../../users/wilo/default.nix
  ];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    extraSpecialArgs = {
      inherit inputs extraArgs;
    };
    users.wilo = {
      _module.args.username = "wilo";
      imports = [ ../../../users/wilo/home.nix ];
    };
  };

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  services.printing.enable = true;

  system.stateVersion = "26.11";
}
