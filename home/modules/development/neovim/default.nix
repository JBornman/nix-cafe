{
  config,
  lib,
  pkgs,
  ...
}:

{
  config = lib.mkIf config.features.development.enable {
    programs.neovim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
    };

    home.packages = with pkgs; [
      git
      curl
      ripgrep
      fd
      fzf
      gcc
      tree-sitter
      nixd
      nixfmt
    ];

    xdg.configFile."nvim" = {
      source = ./config;
      recursive = true;
    };
  };
}
