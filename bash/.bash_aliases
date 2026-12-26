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
alias ocm='opencode mini'

# --- Tools ---
alias vim='nvim'
alias v='nvim'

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
# Default layout and Gruvbox Black colors.
export BAT_THEME="gruvbox-dark"
export FZF_DEFAULT_OPTS="
  --height=40%
  --layout=reverse
  --border
  --inline-info
  --preview-window=right:50%:wrap
  --bind='ctrl-/:toggle-preview'
  --color=bg+:#3c3836,bg:-1,preview-bg:-1,border:#665c54,spinner:#8ec07c,hl:#83a598
  --color=fg:#ebdbb2,header:#83a598,info:#fabd2f,pointer:#fe8019
  --color=marker:#b8bb26,fg+:#ebdbb2,prompt:#fe8019,hl+:#8ec07c"

# Mint/Debian calls fd "fdfind"; also support machines using config links only.
_fzf_fd_command=
if command -v fd &>/dev/null; then
    _fzf_fd_command=fd
elif command -v fdfind &>/dev/null; then
    _fzf_fd_command=fdfind
fi
if [ -n "$_fzf_fd_command" ]; then
    export FZF_DEFAULT_COMMAND="$_fzf_fd_command --type f --hidden --follow --exclude .git"
    export FZF_CTRL_T_COMMAND="$_fzf_fd_command --hidden --follow --exclude .git"
    export FZF_ALT_C_COMMAND="$_fzf_fd_command --type d --hidden --follow --exclude .git"
fi
unset _fzf_fd_command

_fzf_dir_preview='ls -la -- {}'
if command -v eza >/dev/null; then
    _fzf_dir_preview='eza --color=always --tree --level=2 --git-ignore -- {}'
fi
_fzf_file_preview='head -n 300 -- {}'
_fzf_match_preview='cat -n -- {1}'
for _bat in bat batcat; do
    if command -v "$_bat" >/dev/null; then
        _fzf_file_preview="$_bat --style=numbers --color=always --line-range=:300 -- {}"
        _fzf_match_preview="$_bat --style=numbers --color=always --highlight-line {2} -- {1}"
        break
    fi
done
unset _bat
export FZF_CTRL_T_OPTS="--preview 'if [ -d {} ]; then $_fzf_dir_preview; else $_fzf_file_preview; fi'"
export FZF_ALT_C_OPTS="--preview '$_fzf_dir_preview'"

# FZF useful functions
# Search and open file in vim
fzf_vim() {
    local file
    file=$(fzf --preview "$_fzf_file_preview") || return
    if [ -n "$file" ]; then
        nvim -- "$file"
    fi
}
alias fv='fzf_vim'

# Separate fields with tabs so paths can contain spaces and colons.
fr() {
    local hit file line
    if [ "$#" -ne 1 ]; then
        echo 'Usage: fr "pattern"' >&2
        return 2
    fi
    hit=$(rg --line-number --no-heading --no-column --color=never --smart-case \
        --field-match-separator=$'\t' -- "$1" . |
        fzf --delimiter=$'\t' --preview "$_fzf_match_preview" \
            --preview-window='right:50%:+{2}-/2') || return
    IFS=$'\t' read -r file line _ <<< "$hit"
    nvim "+$line" -- "$file"
}

fp() {
    local di
    dir=$(find -H "${1:-$HOME/projects}" -mindepth 1 -maxdepth 1 -type d ! -name '.*' |
        fzf --preview "$_fzf_dir_preview") || return
    cd -- "$dir"
}

# Search and cd into directory
fzf_cd() {
    local dir fd_command
    fd_command=$(command -v fd || command -v fdfind || true)
    if [ -n "$fd_command" ]; then
        dir=$("$fd_command" --type d --hidden --follow --exclude .git 2>/dev/null | fzf --preview "$_fzf_dir_preview")
    else
        dir=$(find . -type d -not -path '*/.git/*' 2>/dev/null | fzf --preview "$_fzf_dir_preview")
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
