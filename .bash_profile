# ~/.bash_profile -- read by login shells (every new Terminal tab on macOS).
# Keep PATH setup here; interactive settings live in ~/.bashrc.

# Homebrew (Apple Silicon)
if [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# User-installed tools (e.g. Claude Code installs here)
export PATH="$HOME/.local/bin:$PATH"

# Load interactive settings
if [ -f ~/.bashrc ]; then
    . ~/.bashrc
fi
