# Shared across machines. Machine-specific settings stay in ~/.zshrc, which
# sources this file (see setup.sh).

# Git completion comes with zsh.
autoload -Uz compinit && compinit

PROMPT='%F{244}%D{%m-%d %H:%M}%f %B%F{yellow}%n%f %F{blue}%~%f %F{green}%(!.#.$)%f%b '

export CLICOLOR=1
export LSCOLORS=ExFxBxDxCxegedabagacad

alias ls='ls -aG'
alias mkdirp='mkdir -p'
alias grep='grep --color=auto'
alias refresh_zsh='source ~/.zshrc'

function grp() {
  grep -rnI --exclude-dir=.git --color=auto "$1" ./
}
