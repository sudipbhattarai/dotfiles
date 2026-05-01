# !/bin/zsh
# vim: ai ts=4 sts=4 et sw=4 ft=sh

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
export HISTCONTROL=ignoreboth
export HISTORY_IGNORE=("clear*|ls*|cl|ll|ls|pwd|exit|vi|cd")
# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)

# Append history after each command instead of only when shell exits
setopt INC_APPEND_HISTORY

# Share history between shells OFF (disable sharing)
unsetopt SHARE_HISTORY

# Use a unique history file per shell session (including tmux pane)
export HISTFILE="$HOME/.zsh_sessions/.zsh_history_$$"
HISTSIZE=10000
SAVEHIST=10000

# HomeBrew
export HOMEBREW_NO_AUTO_UPDATE=1
export HOMEBREW_NO_INSTALL_CLEANUP=1

# Terminal
export TERM=xterm-256color

# Customize time format
export MAX_MEMORY_UNITS='KB'
export TIMEFMT='Time info:
    Command: %J
    User: %U
    System: %S
    CPU: %P
    Total: %*Es
    Max mem: %M KB'
