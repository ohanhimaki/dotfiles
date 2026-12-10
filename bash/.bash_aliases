# --- Easier Navigation ---
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ......='cd ../../../../..'
alias ~='cd ~'

# --- Navigation Shortcuts ---
alias drop='cd ~/Documents/Dropbox'
alias dt='cd ~/Desktop'
alias docs='cd ~/Documents'
alias dl='cd ~/Downloads'
alias dotf='cd ~/dotfiles'

# --- Directory Listing ---
# List in long format, colorized
alias l='ls -lF --color=auto'
# Only directories
alias lsd='ls -d */'
if command -v eza &>/dev/null; then
    alias ls='eza --group-directories-first'
    alias l='eza -lF --group-directories-first'
    alias ll='eza -alF --group-directories-first'
    alias la='eza -a --group-directories-first'
    alias lsd='eza -D --group-directories-first'
    alias lt='eza --tree --level=2 --group-directories-first'
fi
alias lg='lazygit'

# --- Tools ---
alias vim='nvim'
alias v='nvim'
alias v2='NVIM_APPNAME=nvim-v2 nvim'

alias h='herdr'

# Config-only setups may have batcat without bootstrap's bat symlink.
if ! command -v bat &>/dev/null && command -v batcat &>/dev/null; then
    alias bat='batcat'
fi

# Zoxide interactive directory change
zz() {
    local result=$(zoxide query -i)
    if [ -n "$result" ]; then
        cd "$result"
    fi
}

# --- FZF Configuration ---
# Default layout and Tokyo Night (night) colors.
export FZF_DEFAULT_OPTS="
  --height=40%
  --layout=reverse
  --border
  --inline-info
  --preview-window=right:50%:wrap
  --bind='ctrl-/:toggle-preview'
  --color=bg+:#283457,bg:#1a1b26,border:#414868,spinner:#7dcfff,hl:#7aa2f7
  --color=fg:#c0caf5,header:#7aa2f7,info:#e0af68,pointer:#bb9af7
  --color=marker:#9ece6a,fg+:#c0caf5,prompt:#bb9af7,hl+:#7dcfff"

# Mint/Debian calls fd "fdfind"; also support machines using config links only.
_fzf_fd_command=
if command -v fd &>/dev/null; then
    _fzf_fd_command=fd
elif command -v fdfind &>/dev/null; then
    _fzf_fd_command=fdfind
fi
if [ -n "$_fzf_fd_command" ]; then
    export FZF_DEFAULT_COMMAND="$_fzf_fd_command --type f --hidden --follow --exclude .git"
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    export FZF_ALT_C_COMMAND="$_fzf_fd_command --type d --hidden --follow --exclude .git"
fi
unset _fzf_fd_command

# FZF useful functions
# Search and open file in vim
fzf_vim() {
    local file
    file=$(fzf --preview 'if command -v bat >/dev/null 2>&1; then bat --style=numbers --color=always {}; elif command -v batcat >/dev/null 2>&1; then batcat --style=numbers --color=always {}; else cat {}; fi')
    if [ -n "$file" ]; then
        nvim "$file"
    fi
}
alias fv='fzf_vim'

# Search and cd into directory
fzf_cd() {
    local dir fd_command
    fd_command=$(command -v fd || command -v fdfind || true)
    if [ -n "$fd_command" ]; then
        dir=$("$fd_command" --type d --hidden --follow --exclude .git 2>/dev/null | fzf --preview 'ls -la {}')
    else
        dir=$(find . -type d -not -path '*/\.git/*' 2>/dev/null | fzf --preview 'ls -la {}')
    fi
    if [ -n "$dir" ]; then
        cd "$dir"
    fi
}
alias fcd='fzf_cd'

# Kill process with fzf
fzf_kill() {
    local pid
    pid=$(ps -ef | sed 1d | fzf -m --preview 'echo {}' --preview-window=down:3:wrap | awk '{print $2}')
    if [ -n "$pid" ]; then
        echo "$pid" | xargs kill -${1:-9}
    fi
}
alias fkill='fzf_kill'

# Yazi: open and cd to last directory on exit
y() {
    local tmp
    tmp=$(mktemp)
    yazi "$@" --cwd-file="$tmp"
    local cwd
    cwd=$(cat "$tmp")
    if [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && [ -d "$cwd" ]; then
        cd "$cwd"
    fi
    rm -f "$tmp"
}

# Git log browser
fzf_git_log() {
    git log --graph --color=always --format="%C(auto)%h%d %s %C(black)%C(bold)%cr" |
        fzf --ansi --no-sort --reverse --tiebreak=index \
            --preview 'echo {} | grep -o "[a-f0-9]\{7\}" | head -1 | xargs git show --color=always' \
            --bind 'enter:execute(echo {} | grep -o "[a-f0-9]\{7\}" | head -1 | xargs git show --color=always | less -R)'
}
alias fgl='fzf_git_log'
