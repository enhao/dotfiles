# ~/.config/zsh/40-omz-snippets.zsh

# ------------------------------------------------------------
# Oh My Zsh snippets via zinit
# ------------------------------------------------------------
# Keep only the parts still useful after moving features to modern CLI tools.
# Removed: z, autojump, docker, vagrant.

if command -v zinit >/dev/null 2>&1; then
  zinit snippet OMZP::git
  zinit snippet OMZP::gitignore
  zinit snippet OMZP::colored-man-pages
fi
