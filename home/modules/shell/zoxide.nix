
{ config, lib, ... }:

{
  config = lib.mkIf config.features.shell.enable {
    programs.zoxide = {
      enable = true;
      enableZshIntegration = true;
    };
  };
}
