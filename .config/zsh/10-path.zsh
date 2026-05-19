# ~/.config/zsh/10-path.zsh

# ------------------------------------------------------------
# User scripts
# ------------------------------------------------------------

[[ -d "$HOME/bin" ]] && path=("$HOME/bin" $path)

# ------------------------------------------------------------
# Homebrew / Linuxbrew
# ------------------------------------------------------------

# Linuxbrew on WSL2
[[ -d /home/linuxbrew/.linuxbrew/bin ]] && path=(/home/linuxbrew/.linuxbrew/bin $path)
[[ -d /home/linuxbrew/.linuxbrew/sbin ]] && path=(/home/linuxbrew/.linuxbrew/sbin $path)

# macOS Intel fallback
[[ -d /usr/local/bin ]] && path=(/usr/local/bin $path)
[[ -d /usr/local/sbin ]] && path=(/usr/local/sbin $path)

# macOS Apple Silicon fallback
[[ -d /opt/homebrew/bin ]] && path=(/opt/homebrew/bin $path)
[[ -d /opt/homebrew/sbin ]] && path=(/opt/homebrew/sbin $path)

# ------------------------------------------------------------
# User-level package binaries
# ------------------------------------------------------------

[[ -d "$HOME/.npm-global/bin" ]] && path=("$HOME/.npm-global/bin" $path)
[[ -d "$HOME/.cargo/bin" ]] && path=("$HOME/.cargo/bin" $path)
[[ -d "$HOME/go/bin" ]] && path=("$HOME/go/bin" $path)

# pyenv binary path only; full init is kept out intentionally.
if [[ -d "$HOME/.pyenv" ]]; then
  export PYENV_ROOT="$HOME/.pyenv"
  [[ -d "$PYENV_ROOT/bin" ]] && path=("$PYENV_ROOT/bin" $path)
fi

export PATH
