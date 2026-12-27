# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
case $- in
*i*) ;;
*) return ;;
esac

# Let applications launched from the Nix WezTerm pilot use Ubuntu's EGL drivers.
if [[ ${TERM_PROGRAM:-} == WezTerm && ${__EGL_VENDOR_LIBRARY_FILENAMES:-} == /nix/store/*-mesa-*/share/glvnd/egl_vendor.d/50_mesa.json ]]; then
    unset __EGL_VENDOR_LIBRARY_FILENAMES
fi

# Roslyn/Neovim file watchers need more descriptors for large solutions.
# Raise only the soft limit; respect a lower hard limit and existing higher limits.
dotfiles_nofile=$(ulimit -Sn)
if [[ "$dotfiles_nofile" != unlimited && "$dotfiles_nofile" -lt 8192 ]]; then
    ulimit -Sn 8192 2>/dev/null || true
fi
unset dotfiles_nofile

# User-local CLI tools (including Codex)
for tool_dir in "$HOME/.cargo/bin" "$HOME/.local/bin"; do
    case ":$PATH:" in
        *":$tool_dir:"*) ;;
        *) export PATH="$tool_dir:$PATH" ;;
    esac
done
unset tool_dir

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=2000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# Let ** match across subdirectories in pathname expansions.
shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
xterm-color | *-256color) color_prompt=yes ;;
esac

# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
#force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
        # We have color support; assume it's compliant with Ecma-48
        # (ISO/IEC-6429). (Lack of such support is extremely rare, and such
        # a case would tend to support setf rather than setaf.)
        color_prompt=yes
    else
        color_prompt=
    fi
fi

if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm* | rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
    ;;
*) ;;
esac

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# colored GCC warnings and errors
#export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# some more ls aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

dots() {
    python3 "$HOME/dotfiles/scripts/dots.py" "$@"
}

# Add an "alert" alias for long running commands.  Use like so:
#   sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
    if [ -f /usr/share/bash-completion/bash_completion ]; then
        . /usr/share/bash-completion/bash_completion
    elif [ -f /etc/bash_completion ]; then
        . /etc/bash_completion
    fi
fi

# Compatibility for manually extracted Neovim before bootstrap creates its link.
case $(uname -m) in
    x86_64) nvim_arch=x86_64 ;;
    aarch64|arm64) nvim_arch=arm64 ;;
    *) nvim_arch= ;;
esac
if [[ -n "$nvim_arch" && -d "/opt/nvim-linux-$nvim_arch/bin" ]]; then
    case ":$PATH:" in
        *":/opt/nvim-linux-$nvim_arch/bin:"*) ;;
        *) export PATH="$PATH:/opt/nvim-linux-$nvim_arch/bin" ;;
    esac
fi
unset nvim_arch

if command -v zoxide &>/dev/null; then
    eval "$(zoxide init bash)"
fi

# Complete filenames regardless of letter case (readm<Tab> -> README.md).
bind 'set completion-ignore-case on'

# History search with arrow keys - type part of command and press up/down
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'

# fzf - fuzzy finder keybindings and completion
# Key bindings (Ctrl+R for history, Ctrl+T for files, Alt+C for directories)
if command -v fzf &>/dev/null; then
    if fzf_bash=$(fzf --bash 2>/dev/null); then
        eval "$fzf_bash"
    else
        [ -r /usr/share/doc/fzf/examples/key-bindings.bash ] && source /usr/share/doc/fzf/examples/key-bindings.bash
        [ -r /usr/share/doc/fzf/examples/completion.bash ] && source /usr/share/doc/fzf/examples/completion.bash
    fi
    unset fzf_bash
fi

# Cycle completions like PowerShell; Alt+? lists the matches.
bind 'TAB: menu-complete'
bind '"\e[Z": menu-complete-backward'
bind '"\e?": possible-completions'

# Starship prompt
if command -v starship &>/dev/null; then
    eval "$(starship init bash)"
fi

if [ -x "$HOME/.dotnet/dotnet" ]; then
    export DOTNET_ROOT="$HOME/.dotnet"
    case ":$PATH:" in
        *":$HOME/.dotnet:"*) ;;
        *) export PATH="$HOME/.dotnet:$PATH" ;;
    esac
fi
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

case ":$PATH:" in
    *":$HOME/.dotnet/tools:"*) ;;
    *) export PATH="$PATH:$HOME/.dotnet/tools" ;;
esac

# opencode
if [[ -d $HOME/.opencode/bin && ":$PATH:" != *":$HOME/.opencode/bin:"* ]]; then
    export PATH="$HOME/.opencode/bin:$PATH"
fi

# With appendWindowsPath=false, keep selected Windows tools after Linux tools.
if [[ -n ${WSL_DISTRO_NAME:-} ]]; then
    for tool_dir in \
        "/mnt/c/Windows/System32" \
        "/mnt/c/Windows" \
        "/mnt/c/Windows/System32/WindowsPowerShell/v1.0" \
        "/mnt/c/Program Files/PowerShell/7" \
        "/mnt/c/Program Files/Microsoft VS Code/bin" \
        "/mnt/c/Program Files/Neovim/bin" \
        "/mnt/c/Program Files/WezTerm" \
        "/mnt/c/Program Files/Docker/Docker/resources/bin"; do
        [[ -d $tool_dir && ":${PATH,,}:" != *":${tool_dir,,}:"* ]] && PATH+=":$tool_dir"
    done
    export PATH
    unset tool_dir
fi
