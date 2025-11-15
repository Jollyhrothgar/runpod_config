# Minimal bashrc extracted from personal dotfiles
# Suitable for ephemeral runpod instances

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# ============================================================================
# History Configuration
# ============================================================================
HISTCONTROL=ignoreboth
HISTSIZE=100000
SAVEHIST=200000
HISTFILE=~/.bash_history
shopt -s histappend

# Check window size after each command
shopt -s checkwinsize

# Make less more friendly
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# ============================================================================
# Colors
# ============================================================================
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# macOS compatibility
if [[ "$OSTYPE" == "darwin"* ]]; then
    alias ls='ls -G'
fi

# ============================================================================
# Aliases (extracted from my .zshrc)
# ============================================================================
alias ll='ls -alrthG'
alias la='ls -AG'
alias l='ls -CFG'
alias ..='cd ..'
alias ...='cd ../..'

# Git aliases
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate'
alias gd='git diff'

# Python aliases
alias python=python3
alias pip=pip3

# ============================================================================
# Prompt with Git Branch
# ============================================================================
parse_git_branch() {
    git branch 2> /dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/ (\1)/'
}

# Root-aware prompt: red for root, green for normal user
if [ "$EUID" -eq 0 ]; then
    # Root user - red prompt with #
    PS1='\[\033[01;31m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[33m\]$(parse_git_branch)\[\033[00m\]\n# '
else
    # Normal user - green prompt with $
    PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[33m\]$(parse_git_branch)\[\033[00m\]\n\$ '
fi

# ============================================================================
# Vi Mode (my preference)
# ============================================================================
set -o vi

# Better tab completion
bind 'set completion-ignore-case on'
bind 'set show-all-if-ambiguous on'

# ============================================================================
# Utility Functions
# ============================================================================
mkcd() {
    mkdir -p "$1" && cd "$1"
}

# ============================================================================
# PATH
# ============================================================================
[ -d "$HOME/bin" ] && PATH="$HOME/bin:$PATH"
[ -d "$HOME/.local/bin" ] && PATH="$HOME/.local/bin:$PATH"

export PATH
