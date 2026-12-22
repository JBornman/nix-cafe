
{ config, lib, inputs, ... }:

{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  config = lib.mkIf config.features.desktop.enable {
    programs.noctalia.enable = true;
  };
}
