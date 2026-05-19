# ~/.config/zsh/50-modern-cli.zsh

# ------------------------------------------------------------
# fzf official shell integration
# ------------------------------------------------------------

# Legacy fzf install script
[[ -f "$HOME/.fzf.zsh" ]] && source "$HOME/.fzf.zsh"

# Linuxbrew fzf integration fallback
if [[ ! -f "$HOME/.fzf.zsh" ]]; then
  if [[ -f "/home/linuxbrew/.linuxbrew/opt/fzf/shell/key-bindings.zsh" ]]; then
    source "/home/linuxbrew/.linuxbrew/opt/fzf/shell/key-bindings.zsh"
  fi

  if [[ -f "/home/linuxbrew/.linuxbrew/opt/fzf/shell/completion.zsh" ]]; then
    source "/home/linuxbrew/.linuxbrew/opt/fzf/shell/completion.zsh"
  fi
fi

# ------------------------------------------------------------
# zoxide official init
# ------------------------------------------------------------
# This is the accepted official-init exception.
# zoxide shell integration needs generated shell code.

if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh)"
fi

# ------------------------------------------------------------
# yazi official cwd wrapper
# ------------------------------------------------------------

if command -v yazi >/dev/null 2>&1; then
  function y() {
    local tmp cwd

    tmp="$(mktemp -t "yazi-cwd.XXXXXX")" || return
    command yazi "$@" --cwd-file="$tmp"

    if cwd="$(cat "$tmp")" && [[ -n "$cwd" && "$cwd" != "$PWD" ]]; then
      builtin cd -- "$cwd"
    fi

    rm -f -- "$tmp"
  }
fi

# ------------------------------------------------------------
# eza completion paths
# ------------------------------------------------------------

[[ -d /usr/share/zsh/site-functions ]] && fpath=(/usr/share/zsh/site-functions $fpath)
[[ -d /usr/local/share/zsh/site-functions ]] && fpath=(/usr/local/share/zsh/site-functions $fpath)
[[ -d /home/linuxbrew/.linuxbrew/share/zsh/site-functions ]] && fpath=(/home/linuxbrew/.linuxbrew/share/zsh/site-functions $fpath)
[[ -d /opt/homebrew/share/zsh/site-functions ]] && fpath=(/opt/homebrew/share/zsh/site-functions $fpath)
