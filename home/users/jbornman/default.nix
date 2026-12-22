
{
  imports = [
    ../../modules/features.nix

    # Feature imports
    ../../modules/shell
    ../../modules/desktop
    ../../modules/file-management
    ../../modules/terminal

    # Future categories:
    ../../modules/development
    # ../../modules/productivity
    # ../../modules/media
    # ../../modules/communication
    # ../../modules/remote-work
    # ../../modules/utilities
  ];

  home.username = "jbornman";
  home.homeDirectory = "/home/jbornman";

  home.stateVersion = "26.11";

  programs.home-manager.enable = true;

  # Category selection
  # So that an entire category can be disabled if needed
  features = {
    shell.enable = true;
    desktop.enable = true;
    fileManagement.enable = true;
    terminal.enable = true;

    development.enable = true;
    productivity.enable = false;
    media.enable = false;
    communication.enable = false;
    remoteWork.enable = false;
    utilities.enable = false;
  };
}
