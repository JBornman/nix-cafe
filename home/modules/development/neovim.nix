{ config, lib, pkgs, ... }:
{
  config = lib.mkIf config.features.development.enable {
    programs.neovim = {
      enable = true;
      defaultEditor = false;
      viAlias = true;
      vimAlias = true;

      plugins = with pkgs.vimPlugins; [
        vim-nix
        nvim-lspconfig
        conform-nvim
      ];

      initLua = ''
        -- Nix language server
        require("lspconfig").nixd.setup({})

        -- Formatting
        require("conform").setup({
          formatters_by_ft = {
            nix = { "nixfmt" },
          },

          format_on_save = {
            timeout_ms = 500,
            lsp_format = "fallback",
          },
        })

        -- Basic editor preferences
        vim.opt.number = true
        vim.opt.relativenumber = true
        vim.opt.expandtab = true
        vim.opt.shiftwidth = 2
        vim.opt.tabstop = 2
        vim.opt.termguicolors = true
      '';
    };
  };
}
