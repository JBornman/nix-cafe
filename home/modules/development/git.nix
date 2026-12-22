{ config, lib, pkgs, ... }:
{
  config = lib.mkIf config.features.development.enable {
    programs.git.enable = true;

    home.packages = with pkgs; [
      gh
      lazygit
    ];
  };
}
