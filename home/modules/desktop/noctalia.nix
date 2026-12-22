{
  config,
  lib,
  inputs,
  ...
}:

{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  config = lib.mkIf config.features.desktop.enable {
    programs.noctalia = {
      enable = true;

      settings = {
        lockscreen = {
          enabled = true;
          lock_before_suspend = true;
          grace_period_seconds = 0;
        };

        shell = {
          clipboard_enabled = true;
          clipboard_history_max_entries = 100;

          screenshot = {
            annotate = true;
            save_to_file = true;
            copy_to_clipboard = true;
            format = "png";
          };
        };

        idle = {
          behavior_order = [
            "lock"
            "screen-off"
          ];

          behavior = {
            lock = {
              enabled = true;
              timeout = 300;
              action = "lock";
            };

            screen-off = {
              enabled = true;
              timeout = 600;
              action = "screen_off";
            };
          };
        };
      };
    };
  };
}
