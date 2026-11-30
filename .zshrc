# Shared across machines. Machine-specific settings stay in ~/.zshrc, which
# sources this file (see setup.sh).

# Git completion comes with zsh.
autoload -Uz compinit && compinit

PROMPT='%B%F{yellow}%n%f %F{blue}%~%f %F{green}%(!.#.$)%f%b '

export CLICOLOR=1
export LSCOLORS=ExFxBxDxCxegedabagacad

alias ls='ls -aG'
alias mkdirp='mkdir -p'
alias grep='grep --color=auto'
alias refresh_zsh='source ~/.zshrc'

function grp() {
  grep -rnI --exclude-dir=.git --color=auto "$1" ./
}

# Exported, so that a child shell can also go to the checkpoint.
function checkpoint() {
  export "frrakn_checkpoint_dir_$1=$PWD"
}

function gocheck() {
  local variable_name="frrakn_checkpoint_dir_$1"
  cd "${(P)variable_name}"
}
