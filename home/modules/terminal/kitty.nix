{ config, lib, ... }:

{
  config = lib.mkIf config.features.terminal.enable {
    programs.kitty.enable = true;
  };
}