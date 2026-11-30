#!/bin/sh
# Connects this repository to the home directory. Safe to run again.
# ~/.zshrc and ~/.gitconfig stay local files, because tools append
# machine-specific settings to them. They load the shared files from here.
set -eu

dotfiles_dir=$(cd "$(dirname "$0")" && pwd)

mkdir -p ~/.vim/undodir ~/.vim/backup ~/.vim/temp

if [ -e ~/.vimrc ] || [ -L ~/.vimrc ]; then
  echo "~/.vimrc exists. Not changed."
else
  ln -s "$dotfiles_dir/.vimrc" ~/.vimrc
fi

zshrc_source_line="source \"$dotfiles_dir/.zshrc\""
if ! grep -qxF "$zshrc_source_line" ~/.zshrc 2>/dev/null; then
  printf '\n%s\n' "$zshrc_source_line" >> ~/.zshrc
fi

if ! git config --global --get-all include.path |
  grep -qxF "$dotfiles_dir/.gitconfig"; then
  git config --global --add include.path "$dotfiles_dir/.gitconfig"
fi
