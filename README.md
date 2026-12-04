dotfiles
========
bash, git, screen and Emacs configuration for macOS (Apple Silicon,
Homebrew bash as the login shell).

## Install

```sh
# 1. Prerequisites
brew install bash bash-completion@2
brew install --cask emacs-app          # GUI Emacs; `emacs -nw` for the terminal
xcode-select --install                 # git + git completion (skip if already installed)

# 2. Make Homebrew bash the login shell (skip if already done)
echo /opt/homebrew/bin/bash | sudo tee -a /etc/shells
chsh -s /opt/homebrew/bin/bash

# 3. Link the dotfiles into $HOME (existing files are backed up first)
git clone https://github.com/MatthewPhinney/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

Open a new Terminal tab to pick up the changes.

## What's here

| File | Purpose |
|------|---------|
| `.bash_profile` | Login shell: Homebrew + PATH setup, then loads `.bashrc` |
| `.bashrc` | Prompt, eternal history (`~/.bash_eternal_history`), aliases, tab completion |
| `.gitconfig` | git identity, `git hist` alias, macOS keychain credentials |
| `.screenrc` | GNU screen, with the prefix moved to `C-t` so it doesn't clash with Emacs |
| `.emacs.d/init.el` | Emacs settings and key bindings |
| `.emacs.d/lisp/defuns-config.el` | Helper commands used by the key bindings |

Machine-specific shell settings (things that shouldn't be committed) go in
`~/.bashrc_custom`, which `.bashrc` loads if it exists.
