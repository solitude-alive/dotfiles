# --- 1. Instant prompt (must stay at top) ---
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

DOTFILES_ZSH_DIR="${${(%):-%x}:A:h}"

# --- 2. PATH dedup & fallbacks (keep existing priority) ---
typeset -U path PATH
if ! command -v brew >/dev/null 2>&1 && [[ -x /opt/homebrew/bin/brew ]]; then
  _dotfiles_orig_path=("${path[@]}")
  eval "$(/opt/homebrew/bin/brew shellenv)"
  path=("${_dotfiles_orig_path[@]}" "${path[@]}")
  unset _dotfiles_orig_path
fi
path+=("$HOME/.local/bin")

# --- 3. Oh My Zsh, theme & plugins (syntax-highlighting last) ---
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
)
source "$ZSH/oh-my-zsh.sh"

# --- 4. History (after OMZ to override defaults) ---
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_FIND_NO_DUPS
setopt HIST_REDUCE_BLANKS

# Source file if present; warn only on broken symlink
_dotfiles_source() {
  if [[ -f "$1" ]]; then
    source "$1"
  elif [[ -L "$1" && ! -e "$1" ]]; then
    echo "[dotfiles] warning: broken symlink: $1 -> $(readlink "$1")" >&2
  fi
}

# --- 5. Powerlevel10k config ---
_dotfiles_source "$HOME/.p10k.zsh"

# --- 6. Aliases (shared -> platform) ---
_dotfiles_source "$DOTFILES_ZSH_DIR/.zsh_aliases.common"
_dotfiles_source "$HOME/.zsh_aliases"

# --- 7. Local overrides (loaded last so local wins) ---
_dotfiles_source "$HOME/.zshrc.local"

unset DOTFILES_ZSH_DIR
unset -f _dotfiles_source
