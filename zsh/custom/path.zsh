#!/bin/zsh
# vim: ai ts=4 sts=4 et sw=4 ft=sh

# General PATH
PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path for cmake 3.21.4 (brew has newer version which is not compatible with remoll)
# PATH=$HOME/softwares/cmake/cmake-3.21.4-macos10.10-universal/CMake.app/Contents/bin:$PATH

#Add path for qt5
PATH="/opt/homebrew/opt/qt@5/bin:$PATH"
export LDFLAGS="-L/opt/homebrew/opt/qt@5/lib"
export CPPFLAGS="-I/opt/homebrew/opt/qt@5/include"
export PKG_CONFIG_PATH="/opt/homebrew/opt/qt@5/lib/pkgconfig"

# Nvim remote server
# export NVIM_LISTEN_ADDRESS="/tmp/nvimsocket"

# Setting PATH for Python 3.10
# The original version is saved in .bash_profile.pysave
# PATH="/Library/Frameworks/Python.framework/Versions/3.10/bin:${PATH}"

# Setting PATH for Python 3.9
# The original version is saved in .bash_profile.pysave
# PATH="/Library/Frameworks/Python.framework/Versions/3.9/bin:${PATH}"

# Other PATH variables
PATH=$HOME/.local/bin:$PATH
PATH=/usr/local/texlive/2025/bin/universal-darwin/:$PATH

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/Applications/anaconda3/bin/conda' 'shell.bash' 'hook' 2>/dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/Applications/anaconda3/etc/profile.d/conda.sh" ]; then
        . "/Applications/anaconda3/etc/profile.d/conda.sh"
    else
        export PATH="/Applications/anaconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

# Conda deactive (change as per requirement)
conda activate moller

# Conda argument tab autocomplete
# eval "$(register-python-argcomplete conda)"

# Final export PATH
export PATH
