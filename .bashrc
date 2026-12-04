# ~/.bashrc -- interactive bash settings (macOS, Homebrew bash).

# Stop here for non-interactive shells (scripts, scp, rsync).
[[ $- == *i* ]] || return

## ---------------------------------------------
## -- 1) Prompt, window title and history     --
## ---------------------------------------------

# Window title: user@host:dir
_set_title() {
    case $TERM in
        xterm*) printf '\033]0;%s@%s:%s\007' "$USER" "${HOSTNAME%%.*}" "${PWD/#$HOME/~}" ;;
        screen*) printf '\033_%s@%s:%s\033\\' "$USER" "${HOSTNAME%%.*}" "${PWD/#$HOME/~}" ;;
    esac
}

# Bash eternal history
# --------------------
# After each command, append a line with the last command (and some
# metadata) to ~/.bash_eternal_history. Adapted from
# http://www.debian-administration.org/articles/543.
#
# Tab-delimited columns: pid, user, hostname, screen window,
# date, time, year, epoch seconds, working directory + command.
_eternal_history() {
    printf '%s\t%s\t%s\tscreen %s\t%s\t%s%s\n' \
        "$$" "$USER" "$HOSTNAME" "$WINDOW" \
        "$(date '+%D%t%T%t%Y%t%s')" "$PWD" "$(history 1)" \
        >> ~/.bash_eternal_history
}

# Append to macOS Terminal's own PROMPT_COMMAND instead of replacing it
# (that keeps "new tab opens in the same directory" working). The guard
# avoids adding it twice when you re-run `source ~/.bashrc`.
if [[ $PROMPT_COMMAND != *_eternal_history* ]]; then
    PROMPT_COMMAND="${PROMPT_COMMAND:+$PROMPT_COMMAND; }_set_title; _eternal_history"
fi

shopt -s histappend checkwinsize
HISTSIZE=10000
HISTFILESIZE=20000

# Prompt: blue [user@host:dir]$
# See: http://www.ukuug.org/events/linux2003/papers/bash_tips/
PS1='\[\033[0;34m\][\u@\h:\w]$\[\033[0m\] '

## -----------------------
## -- 2) Set up aliases --
## -----------------------

# 2.1) Safety
alias rm="rm -i"
alias mv="mv -i"
alias cp="cp -i"
set -o noclobber

# 2.2) Listing, directories, and motion
alias ll="ls -lrtG"
alias la="ls -alrtG"
alias l="ls -CF"
alias m='less'
alias ..='cd ..'
alias ...='cd ../..'
alias md='mkdir'
alias cl='clear'
alias du='du -ch'
alias treeacl='tree -A -C -L 2'
ff() { find . -name "*$1*" -ls; }   # find files whose name contains $1

# 2.3) Text and editor commands
alias em='emacs -nw'      # terminal Emacs (plain `emacs` opens the GUI app)
alias eqq='emacs -nw -Q'  # no config, terminal
export EDITOR='emacs -nw'
export VISUAL='emacs -nw'

# 2.4) grep: highlight matches (red is the default color)
alias grep='grep --color=auto'

# 2.5) Locale: UTF-8 everywhere, but byte-order sorting (GNU-style
# predictable `sort`/`ls` ordering).
export LANG=en_US.UTF-8
export LC_COLLATE=C

# 2.6) git
alias gp="git push"
alias ga="git add --all"
alias gc="git commit"
alias gcm="git commit -m"
alias gcf="git commit --amend --no-edit"
alias gs="git status"
# Create a timestamped pr/ branch and push it
newpr() {
    local branch="pr/$(date +%y%m%d%H%M%S)"
    git checkout -b "$branch" && git push -u origin "$branch"
}

## -------------------------
## -- 3) Tab completion   --
## -------------------------

# bash-completion@2 (brew install bash-completion@2). It also loads
# completions for Homebrew-installed tools such as `pass` and `brew`.
if [[ -r "${HOMEBREW_PREFIX:-/opt/homebrew}/etc/profile.d/bash_completion.sh" ]]; then
    . "${HOMEBREW_PREFIX:-/opt/homebrew}/etc/profile.d/bash_completion.sh"
fi

# git completion, from Apple's Command Line Tools (or Xcode)
if ! declare -F __git_complete >/dev/null; then
    for f in /Library/Developer/CommandLineTools/usr/share/git-core/git-completion.bash \
             /Applications/Xcode.app/Contents/Developer/usr/share/git-core/git-completion.bash; do
        if [[ -r $f ]]; then . "$f"; break; fi
    done
fi
# Make the git aliases above tab-complete too
if declare -F __git_complete >/dev/null; then
    __git_complete gp _git_push
    __git_complete ga _git_add
    __git_complete gc _git_commit
    __git_complete gs _git_status
fi

## -------------------------
## -- 4) Local + greeting  --
## -------------------------

# Machine-specific settings that shouldn't be in this repo
[[ -f ~/.bashrc_custom ]] && . ~/.bashrc_custom

echo "Greetings, $USER."
echo "Today is" $(date +"%A, %B %-d, %Y")
