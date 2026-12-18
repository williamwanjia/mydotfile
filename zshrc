# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

# bindkey -v  # for vi mode

bindkey '`' autosuggest-accept


# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# Custom Aliases
basedocker() {
    z drone lib docker &&
    docker compose run --rm drone_dev_jazzy tmux
}

alias slam_cp="rsync -ap --exclude 'data' --exclude 'result' --exclude '*.log' --exclude '*.html' --exclude '*.zip' "


## Starship prompt
eval "$(starship init zsh)"

export PATH=$PATH:~/.local/bin

# for autojump
# this might be to old
# [[ -s /home/jia.wan/.autojump/etc/profile.d/autojump.sh ]] && source /home/jia.wan/.autojump/etc/profile.d/autojump.sh
. /usr/share/autojump/autojump.sh

autoload -U compinit && compinit -u

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

source /opt/ros/jazzy/setup.zsh
source /home/jia.wan/ros2_ws/install/setup.zsh

# path for python
# SUNDAEPATH=/home/jia.wan/Documents/02_FlandersMake/01_Project/91_Lib/drone_lib_ros2/SUNDAE
OASEPATH=/home/jia.wan/Documents/02_FlandersMake/01_Project/91_Lib/drone_lib_ros2/SUNDAE/oase_binary/dev/linux-x64/python/3.12
# SLAMPATH=/home/jia.wan/Documents/02_FlandersMake/01_Project/91_Lib/alarmm/SLAMTest2/src/

export PYTHONPATH=$SUNDAEPATH:$OASEPATH:$PYTHONPATH
# export PYTHONPATH=$SUNDAEPATH:$OASEPATH:$PYTHONPATH:$SLAMPATH

export EDITOR="nvim"
export GIT_EDITOR="nvim"

export PATH="$HOME/.local/share/nvim/mason/bin:$PATH"

export PATH="$HOME/.fzf/bin:$PATH"

export PATH=$PATH:/usr/local/go/bin

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

eval "$(zoxide init zsh)"

alias pinta="flatpak run com.github.PintaProject.Pinta"

alias zshrc="nvim ~/.zshrc"

alias cpwd="pwd | xclip -selection clipboard"

getreport() {
    scp vitroserver:/mnt/disk2/Projects/ALARMM/Proj_ALARMM_SLAMTest/Env_Lommel_AMR/Traj_$1/report_Lommel_AMR_$1.html ./ && google-chrome report_Lommel_AMR_$1.html
}

# opencode
export PATH=/home/jia.wan/.opencode/bin:$PATH

# >>> Codex installer >>>
export PATH="/home/jia.wan/.local/bin:$PATH"
# <<< Codex installer <<<
