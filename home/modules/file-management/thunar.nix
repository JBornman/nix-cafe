{ config, lib, pkgs, ... }:

{
  config = lib.mkIf config.features.fileManagement.enable {
    home.packages = [
      pkgs.thunar
    ];
  };
}