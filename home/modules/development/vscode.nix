{ config, lib, pkgs, ... }:
{
  config = lib.mkIf config.features.development.enable {
    programs.vscode = {
      enable = true;
      package = pkgs.vscode;

      profiles.default = {
        extensions = with pkgs.vscode-extensions; [
          jnoortheen.nix-ide
        ];

        userSettings = {
          "editor.formatOnSave" = true;

          "[nix]" = {
            "editor.defaultFormatter" = "jnoortheen.nix-ide";
          };

          "nix.serverPath" = "nixd";
          "nix.formatterPath" = "nixfmt";
        };
      };
    };
  };
}
