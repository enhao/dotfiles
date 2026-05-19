# ~/.config/zsh/60-languages.zsh

# ------------------------------------------------------------
# Node.js
# ------------------------------------------------------------

export NODE_OPTIONS='--max_old_space_size=2048'

# ------------------------------------------------------------
# pyenv
# ------------------------------------------------------------

export PYENV_VIRTUALENVWRAPPER_PREFER_PYVENV='true'

# Conservative mode:
# pyenv binary path is added in 10-path.zsh.
# Full pyenv shell integration is intentionally disabled by default.
#
# Enable only if needed:
#
# if command -v pyenv >/dev/null 2>&1; then
#   eval "$(pyenv init - zsh)"
#   if [[ -n "$PYENV_ROOT" && -x "$PYENV_ROOT/shims/virtualenv" ]]; then
#     eval "$(pyenv virtualenv-init -)"
#   fi
# fi
