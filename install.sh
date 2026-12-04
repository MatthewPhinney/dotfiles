#!/usr/bin/env bash
# Link these dotfiles into $HOME. Safe to re-run.
# Any existing file that would be replaced is moved to ~/dotfiles_backup_<timestamp>/.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP="$HOME/dotfiles_backup_$(date +%Y%m%d%H%M%S)"

# Emacs: link only init.el and lisp/, so files Emacs creates at runtime
# (packages, recentf, custom.el, caches) stay out of the repo.
LINKS=(
    .bash_profile
    .bashrc
    .gitconfig
    .screenrc
    .emacs.d/init.el
    .emacs.d/lisp
)

for rel in "${LINKS[@]}"; do
    src="$DOTFILES/$rel"
    dest="$HOME/$rel"
    mkdir -p "$(dirname "$dest")"

    if [[ -L $dest && "$(readlink "$dest")" == "$src" ]]; then
        echo "ok        ~/$rel"
        continue
    fi
    if [[ -e $dest || -L $dest ]]; then
        mkdir -p "$BACKUP/$(dirname "$rel")"
        mv "$dest" "$BACKUP/$rel"
        echo "backed up ~/$rel -> $BACKUP/$rel"
    fi
    ln -s "$src" "$dest"
    echo "linked    ~/$rel"
done

echo
echo "Done. Open a new Terminal tab to load the new shell settings."
