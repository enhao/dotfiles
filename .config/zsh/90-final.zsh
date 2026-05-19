# ~/.config/zsh/90-final.zsh

# ------------------------------------------------------------
# Completion
# ------------------------------------------------------------

autoload -Uz compinit

if [[ -n "$ZSH_COMPDUMP" ]]; then
  compinit -d "$ZSH_COMPDUMP"
else
  compinit
fi

# ------------------------------------------------------------
# zsh-autosuggestions
# ------------------------------------------------------------

if command -v zinit >/dev/null 2>&1; then
  zinit light zsh-users/zsh-autosuggestions
fi

# ------------------------------------------------------------
# zsh-syntax-highlighting
# ------------------------------------------------------------
# Must be sourced late, after widgets/completion are ready.

if command -v zinit >/dev/null 2>&1; then
  zinit light zsh-users/zsh-syntax-highlighting
fi

# ------------------------------------------------------------
# Powerlevel10k config
# ------------------------------------------------------------

[[ -f "$HOME/.p10k.zsh" ]] && source "$HOME/.p10k.zsh"
