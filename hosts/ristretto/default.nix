
{
  imports = [
    ./hardware-configuration.nix

    ./modules/boot.nix
    ./modules/networking.nix
    ./modules/system.nix
    ./modules/desktop.nix
  ];

  networking.hostName = "ristretto";
}
