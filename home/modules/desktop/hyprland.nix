
{ config, lib, ... }:

{
  config = lib.mkIf config.features.desktop.enable {
    xdg.portal.config.common.default = [
      "hyprland"
      "gtk"
    ];

    wayland.windowManager.hyprland = {
      enable = true;

      # Hyprland is installed by the NixOS module.
      package = null;

      # UWSM handles session management at the NixOS level.
      systemd.enable = false;

      # Hyprland 0.57 uses Lua exclusively.
      configType = "lua";

      # Hyprland config file (dotfile).
      extraConfig = ''
      -- Start Noctalia when Hyprland starts
      hl.on("hyprland.start", function()
        hl.exec_cmd("noctalia")
      end)

      -- Main modifier: Windows key
      local mainMod = "SUPER"

      -- Applications
      hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd("kitty"))
      hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("thunar"))

      -- Session
      hl.bind(mainMod .. " + L",
        hl.dsp.exec_cmd("noctalia msg session lock"))
      
      -- Screenshot
      hl.bind(mainMod .. " + SHIFT + S",
        hl.dsp.exec_cmd("noctalia msg screenshot-region --annotate"))

      -- Window management
      hl.bind(mainMod .. " + Q", hl.dsp.window.close())
      hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())

      -- Mouse controls
      -- SUPER + Left mouse button: move window
      hl.bind(mainMod .. " + mouse:272",
        hl.dsp.window.drag(),
        { mouse = true })

      -- SUPER + Right mouse button: resize window
      hl.bind(mainMod .. " + mouse:273",
        hl.dsp.window.resize(),
        { mouse = true })

      -- Focus windows using arrow keys
      hl.bind(mainMod .. " + LEFT", hl.dsp.focus({ direction = "left" }))
      hl.bind(mainMod .. " + RIGHT", hl.dsp.focus({ direction = "right" }))
      hl.bind(mainMod .. " + UP", hl.dsp.focus({ direction = "up" }))
      hl.bind(mainMod .. " + DOWN", hl.dsp.focus({ direction = "down" }))

      -- Move windows using SHIFT + arrow keys
      hl.bind(mainMod .. " + SHIFT + LEFT", hl.dsp.window.move({ direction = "left" }))
      hl.bind(mainMod .. " + SHIFT + RIGHT", hl.dsp.window.move({ direction = "right" }))
      hl.bind(mainMod .. " + SHIFT + UP", hl.dsp.window.move({ direction = "up" }))
      hl.bind(mainMod .. " + SHIFT + DOWN", hl.dsp.window.move({ direction = "down" }))

      -- Workspaces 1-10 (10 is accessed using 0)
      for i = 1, 10 do
        local key = i % 10

        hl.bind(mainMod .. " + " .. key,
          hl.dsp.focus({ workspace = i }))

        hl.bind(mainMod .. " + SHIFT + " .. key,
          hl.dsp.window.move({ workspace = i }))
      end
    '';
    };
  };
}
