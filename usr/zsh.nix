{ config, lib, pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    oh-my-zsh = {
      enable = true;
      theme = "robbyrussell";
      custom = "$HOME/.oh-my-zsh";
      plugins = [ "git" ];
    };

    shellAliases = {
      sd = "cd \"\$(find $HOME -type d ! -path '*/.*' 2>/dev/null | fzf)\" && clear";
      nix-shell = "nix-shell --run $SHELL";
      wake = "wakeonlan 10:FF:E0:A2:8C:75 -i $(nslookup dwelling.tplinkdns.com | grep -v '127' | grep 'Address: ' | sed 's/Address: //')";
    };

    initContent = ''
      if command -v tmux &> /dev/null && [ -n "$PS2" ] && [[ ! "$TERM" =~ screen ]] && [[ ! "$TERM" =~ tmux ]] && [ -z "$TMUX" ] && { [ -n "$WAYLAND_DISPLAY" ] || [ "$XDG_VTNR" = "1" ]; }; then
        exec tmux
          fi
          export PATH="$PATH:/opt/nvim-linux64/bin:/usr/lib:$HOME/.local/bin:/usr/bin:/run/current-system/sw/bin/"
          export MANPAGER='nvim +Man!'
          export NIXPKGS_ALLOW_UNFREE=1

      # Force steady block cursor in zsh (vi-mode aware)
          function _cursor_block { print -n '\e[2 q' }
      function zle-line-init { _cursor_block }
      function zle-line-finish { _cursor_block }
      function zle-keymap-select {
        case $KEYMAP in
          vicmd) _cursor_block ;;
          viins|main) _cursor_block ;;
        esac
      }
      function preexec { _cursor_block }
      zle -N zle-line-init
      zle -N zle-line-finish
      zle -N zle-keymap-select

      autoload -U history-search-end
      zle -N history-beginning-search-backward-end history-search-end
      zle -N history-beginning-search-forward-end history-search-end
      bindkey '^P' history-beginning-search-backward-end
      bindkey '^N' history-beginning-search-forward-end

      export SWAYSOCK=$(ls /run/user/1000/sway-ipc.*.sock | head -n1)
      export PATH="$HOME/.cargo/bin:$PATH"
  
      eval "$(devenv hook zsh -- --quiet)"
      '';

  };
}
