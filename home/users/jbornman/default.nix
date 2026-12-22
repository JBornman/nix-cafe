
{
  imports = [
    ../../modules/features.nix

    # Feature imports
    ../../modules/shell
    ../../modules/desktop

    # Future categories:
    # ../../modules/terminal
    # ../../modules/development
    # ../../modules/productivity
    # ../../modules/media
    # ../../modules/communication
    # ../../modules/remote-work
    # ../../modules/file-management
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

    terminal.enable = false;
    development.enable = false;
    productivity.enable = false;
    media.enable = false;
    communication.enable = false;
    remoteWork.enable = false;
    fileManagement.enable = false;
    utilities.enable = false;
  };
}
