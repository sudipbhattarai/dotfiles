#!/bin/zsh
# vim: ai ts=4 sts=4 et sw=4 ft=sh

# some more ls aliases
alias ls='lsd --color=auto --ignore-glob=.DS_Store'
alias ll='ls -AlFh'
alias la='ls -A'
alias l='ls -lh'
alias lt='ls -altrh'
alias ld='ls -d -- */'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

## Personal aliases
# Servers alias
alias daq3="ssh -Y daq@daq3.physics.isu.edu"
alias daq4="ssh -Y daq@daq4.physics.isu.edu"
alias daq5="ssh -Y daq@daq3.physics.isu.edu"
alias rocdaq3="ssh -Y root@rocdaq3.physics.isu.edu"
alias rocdaq4="ssh -Y root@rocdaq4.physics.isu.edu"
alias rocdaq5="ssh -Y root@rocdaq5.physics.isu.edu"
alias pi="ssh -Y pi@134.50.103.94"
alias minerve="ssh -Y bhatsudi@minerve.cose.isu.edu"
alias thorshammer="ssh -Y bhatsudi@thorshammer.rdc.isu.edu"
alias ragnarok="ssh -Y bhatsudi@ragnarok.cose.isu.edu"
alias ifarm="ssh -XY ifarm"

# Local directories aliases
alias remoll="cd ~/moller/softwares/remoll-zone/remoll/"
alias qsim="cd ~/moller/softwares/qsim-zone/qsim-moller/"
alias analysis="cd ~/moller/analysis/"
alias moller="cd ~/moller/"
alias notes="cd ~/moller/documentation/notes/MOLLERnote/"
alias ..="cd ../"
alias ...="cd ../../"
alias ....="cd ../../../"
alias ....="cd ../../../../"

# Git aliases
alias glog="git log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit"
alias gst="git status"
alias gbr="git branch"

# Local applications aliase
alias root="root -l --web=off"
alias reroot="~/moller/softwares/remoll-zone/remoll/build/reroot -l --web=chrome"
alias ql="qlmanage -p"
alias vi="nvim"
alias vif='nvim $(fzf)'
alias nvimlisten='nvim --listen /tmp/nvimsocket'
alias codef='code $(fzf)'
alias rootf='rootbrowse --web chrome $(fzf)'
alias openf='open $(fzf)'
alias diff='diff --color=auto' # colorful, side-by-side
alias cl='clear -x'
alias cld='clear -x && cd'
alias cp="cp -a"
alias duse='du -h -d 1'
alias sq='squeue -u sudip'
alias nq='echo Running :: $(squeue --user $(whoami) | awk '\''{print $5}'\'' | grep R | wc -l)  Pending :: $(squeue --user $(whoami) | awk '\''{print $5}'\''| grep PD | wc -l)'
alias nq2='echo -e "\033[1;32mRunning\033[0m :: $(squeue -u $(whoami) | awk '\''{print $5}'\'' | grep -c "^R")  \033[1;33mPending\033[0m :: $(squeue -u $(whoami) | awk '\''{print $5}'\'' | grep -c "^PD")"'

alias gdmlview="~/moller/softwares/gdmlview/build/gdmlview -g"
alias nproc="sysctl -n hw.physicalcpu"
alias rm="trash -v"

alias src="source ~/.zshrc"
