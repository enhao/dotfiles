# ~/.config/zsh/00-core.zsh

# ------------------------------------------------------------
# Core shell behavior
# ------------------------------------------------------------

setopt auto_cd
setopt auto_pushd
setopt pushd_ignore_dups
setopt pushd_silent

setopt hist_ignore_dups
setopt hist_ignore_all_dups
setopt hist_ignore_space
setopt hist_reduce_blanks
setopt share_history
setopt inc_append_history
setopt extended_history

setopt no_beep
setopt interactive_comments

# ------------------------------------------------------------
# History
# ------------------------------------------------------------

HISTSIZE=10000
SAVEHIST=10000
HISTFILE="$HOME/.zsh_history"

# ------------------------------------------------------------
# Locale
# ------------------------------------------------------------

export LANG="${LANG:-en_US.UTF-8}"
export LC_ALL="${LC_ALL:-en_US.UTF-8}"

# ------------------------------------------------------------
# Editor
# ------------------------------------------------------------

export EDITOR="${EDITOR:-vim}"
export VISUAL="${VISUAL:-vim}"
