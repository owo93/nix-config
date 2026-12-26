{
  username,
  hostname,
  ...
}:
{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
    ../../modules/system/shared
    ../../modules/system/nixos/desktop.nix
    ../../modules/system/nixos/audio.nix
    ../../modules/system/nixos/networking.nix

    ../../users/${username}
  ];

  networking.hostName = hostname;

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  services.printing.enable = true;

  system.stateVersion = "26.11";
}
