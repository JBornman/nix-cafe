{ config, lib, pkgs, ... }:
{
  config = lib.mkIf config.features.development.enable {
    home.packages = with pkgs; [
      nixd
      nixfmt
    ];
  };
}
