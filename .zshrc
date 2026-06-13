# ─────────────────────────────────────────────
#  .zshrc — Config Dev Terminal
# ─────────────────────────────────────────────

export ZSH="$HOME/.oh-my-zsh"

# --- Oh My Zsh
ZSH_THEME=""   # usando Starship, sem tema do OMZ
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
  zsh-history-substring-search
  docker
  npm
  python
  sudo
  z
)
source $ZSH/oh-my-zsh.sh

# --- Starship
eval "$(starship init zsh)"

# --- PATH
export PATH="$HOME/.local/bin:$HOME/bin:/usr/local/bin:$PATH"

# --- Histórico melhorado
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history
setopt HIST_IGNORE_DUPS
setopt HIST_FIND_NO_DUPS
setopt SHARE_HISTORY

# --- FZF
[ -f /usr/share/doc/fzf/examples/key-bindings.zsh ] && \
  source /usr/share/doc/fzf/examples/key-bindings.zsh
export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border --color=fg:#cdd6f4,bg:#1e1e2e,hl:#89b4fa'
export FZF_DEFAULT_COMMAND='rg --files --hidden --follow --glob "!.git"'

# --- Aliases: Navegação
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias ll='lsd -la --group-dirs first'
alias ls='lsd --group-dirs first'
alias lt='lsd --tree --depth 2'
alias cat='bat --style=plain'
alias grep='rg'
alias find='fd'

# --- Aliases: Git
alias g='git'
alias gs='git status -sb'
alias ga='git add'
alias gaa='git add .'
alias gc='git commit -m'
alias gca='git commit --amend'
alias gco='git checkout'
alias gcb='git checkout -b'
alias gp='git push'
alias gpl='git pull'
alias gl='git log --oneline --graph --decorate --color'
alias gd='git diff'
alias gds='git diff --staged'

# --- Aliases: Dev
alias py='python3'
alias pip='pip3'
alias serve='python3 -m http.server 8000'
alias ports='ss -tulnp'
alias myip='curl -s https://ipinfo.io/ip'
alias weather='curl wttr.in'
alias tf='tail -f'

# --- Aliases: Sistema
alias update='sudo apt update && sudo apt upgrade -y'
alias install='sudo apt install'
alias remove='sudo apt remove'
alias cls='clear'
alias h='history | fzf'
alias top='htop'
alias df='df -h'
alias du='du -sh'

# --- Funções úteis

# Criar pasta e entrar nela
mkcd() { mkdir -p "$1" && cd "$1"; }

# Backup rápido de um arquivo
bak() { cp "$1" "$1.bak.$(date +%Y%m%d_%H%M%S)"; echo "Backup: $1.bak.*"; }

# Extrator universal
extract() {
  case "$1" in
    *.tar.gz|*.tgz)   tar xzf "$1"  ;;
    *.tar.bz2|*.tbz2) tar xjf "$1"  ;;
    *.tar.xz)         tar xJf "$1"  ;;
    *.zip)            unzip "$1"    ;;
    *.gz)             gunzip "$1"   ;;
    *.rar)            unrar x "$1"  ;;
    *.7z)             7z x "$1"     ;;
    *)                echo "Formato desconhecido: $1" ;;
  esac
}

# Buscar na história com fzf
fh() {
  eval $( ([ -n "$ZSH_NAME" ] && fc -l 1 || history) | fzf +s --tac | sed -r 's/ *[0-9]*\*? *//' | sed -r 's/\\/\\\\/g')
}

# Git add, commit e push em um comando
gquick() { git add . && git commit -m "$1" && git push; }

# Mostrar info do projeto
info() {
  echo ""
  echo "📁 Diretório: $(pwd)"
  echo "🌿 Branch:    $(git branch --show-current 2>/dev/null || echo 'N/A')"
  echo "📦 Node:      $(node -v 2>/dev/null || echo 'N/A')"
  echo "🐍 Python:    $(python3 --version 2>/dev/null || echo 'N/A')"
  echo ""
}

# --- Boas-vindas ao abrir o terminal
echo ""
neofetch --config none --ascii_distro $(lsb_release -si 2>/dev/null || echo "Linux") 2>/dev/null || neofetch 2>/dev/null || true
echo ""
