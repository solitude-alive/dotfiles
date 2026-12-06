# Main Zsh config, sourced by ~/.zshrc.
# Machine-specific settings belong in ~/.zshrc.local (loaded last).

# --- 1. Instant prompt (must stay at top) ---
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# --- 2. PATH (dedup; ~/.local/bin > Homebrew > system) ---
typeset -U path PATH
# Fallback for non-login shells (e.g. IDE terminals) where ~/.zprofile was skipped
if (( ! $+commands[brew] )) && [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi
path=("$HOME/.local/bin"(N-/) $path)

# --- 3. Oh My Zsh, theme & plugins (syntax-highlighting last) ---
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
)
source "$ZSH/oh-my-zsh.sh"

# --- 4. History (OMZ defaults: HISTSIZE=50000, SAVEHIST=10000) ---
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_ALL_DUPS # drop older duplicate when a command is re-run
setopt HIST_REDUCE_BLANKS

# Return 0 if file exists; warn on broken symlink.
# NOTE: never `source` inside a function -- typeset/local/trap in the
# sourced file would become function-scoped.
_dotfiles_has() {
  [[ -L "$1" && ! -e "$1" ]] && print -ru2 -- "[dotfiles] warning: broken symlink: $1 -> $(readlink "$1")"
  [[ -f "$1" ]]
}

# --- 5. Powerlevel10k config ---
_dotfiles_has "$HOME/.p10k.zsh" && source "$HOME/.p10k.zsh"

# --- 6. Aliases (shared -> platform) ---
_dotfiles_has "$HOME/.zsh_aliases.common" && source "$HOME/.zsh_aliases.common"
_dotfiles_has "$HOME/.zsh_aliases" && source "$HOME/.zsh_aliases"

# --- 7. Local overrides (loaded last so local wins) ---
_dotfiles_has "$HOME/.zshrc.local" && source "$HOME/.zshrc.local"

unset -f _dotfiles_has
