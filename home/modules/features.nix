
{ lib, ... }:

{
  options.features = {
    shell.enable = lib.mkEnableOption "shell tools and configuration";
    desktop.enable = lib.mkEnableOption "desktop environment";
    
    terminal.enable = lib.mkEnableOption "terminal applications";
    development.enable = lib.mkEnableOption "development tools";
    productivity.enable = lib.mkEnableOption "productivity applications";
    media.enable = lib.mkEnableOption "media applications";
    communication.enable = lib.mkEnableOption "communication applications";
    remoteWork.enable = lib.mkEnableOption "remote work applications";
    fileManagement.enable = lib.mkEnableOption "file management tools";
    utilities.enable = lib.mkEnableOption "desktop utilities";
  };
}
