# ~/.config/zsh/30-prompt.zsh

# ------------------------------------------------------------
# Powerlevel10k
# ------------------------------------------------------------
# Do not lazy-load p10k.
# Powerlevel10k officially recommends only depth=1 with zinit.

if command -v zinit >/dev/null 2>&1; then
  zinit ice depth=1
  zinit light romkatv/powerlevel10k
fi
