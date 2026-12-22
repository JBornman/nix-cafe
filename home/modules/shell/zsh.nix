
{ config, lib, ... }:

{
  config = lib.mkIf config.features.shell.enable {
    programs.zsh = {
      enable = true;

      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      history = {
        size = 10000;
        save = 10000;
        share = true;
        ignoreDups = true;
        ignoreSpace = true;
        extended = true;
      };

      shellAliases = {
        ll = "ls -lah";
        la = "ls -A";
        ".." = "cd ..";
        "..." = "cd ../..";
      };

      initContent = ''
      autoload -Uz vcs_info
      precmd() { vcs_info }

      zstyle ':vcs_info:git:*' formats '[%b]'
      zstyle ':vcs_info:git:*' actionformats '[%b|%a]'

      setopt PROMPT_SUBST

      PROMPT='%T %~ ''${vcs_info_msg_0_}
      -> %# '
    '';

    };
  };
}