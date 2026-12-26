{
  username,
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

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  services.printing.enable = true;
  programs.zsh.enable = true;

  system.stateVersion = "26.11";
}
