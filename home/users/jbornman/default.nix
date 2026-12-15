
{ ... }:

{
  home.username = "jbornman";
  home.homeDirectory = "/home/jbornman";

  # Compatibility baseline for Home Manager.
  home.stateVersion = "26.11";

  # Allow Home Manager to manage itself.
  programs.home-manager.enable = true;
}
