# ~/.zshrc

export ZSH_CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/zsh"

# Powerlevel10k instant prompt: keep this near the top.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

for zsh_config in \
  "$ZSH_CONFIG_DIR/00-core.zsh" \
  "$ZSH_CONFIG_DIR/10-path.zsh" \
  "$ZSH_CONFIG_DIR/20-zinit.zsh" \
  "$ZSH_CONFIG_DIR/30-prompt.zsh" \
  "$ZSH_CONFIG_DIR/40-omz-snippets.zsh" \
  "$ZSH_CONFIG_DIR/50-modern-cli.zsh" \
  "$ZSH_CONFIG_DIR/60-languages.zsh" \
  "$ZSH_CONFIG_DIR/70-aliases.zsh" \
  "$ZSH_CONFIG_DIR/90-final.zsh"
do
  [[ -f "$zsh_config" ]] && source "$zsh_config"
done

unset zsh_config
