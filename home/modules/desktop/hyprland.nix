
{ config, lib, ... }:

{
  config = lib.mkIf config.features.desktop.enable {
    wayland.windowManager.hyprland = {
      enable = true;

      # Hyprland is installed by the NixOS module.
      package = null;

      # UWSM handles session management at the NixOS level.
      systemd.enable = false;

      # Hyprland 0.57 uses Lua exclusively.
      configType = "lua";

      # Start Noctalia when Hyprland starts.
      extraConfig = ''
        hl.on("hyprland.start", function()
          hl.exec_cmd("noctalia")
        end)
      '';
    };
  };
}
