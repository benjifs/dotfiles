# Disable .zsh_sessions
# https://superuser.com/a/1610999
export SHELL_SESSIONS_DISABLE=1

export GNUPGHOME="$XDG_CONFIG_HOME/gnupg"

# Set workspace
export WORKSPACE=$HOME/workspace

# Make nvim the default editor.
export EDITOR=nvim

# Prefer US English and use UTF-8.
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# Don't clear the screen after quitting a manual page.
export MANPAGER='less -X'

if [ -x /opt/homebrew/bin/brew ]; then            # Apple Silicon
	eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -x /usr/local/bin/brew ]; then             # Intel
	eval "$(/usr/local/bin/brew shellenv)"
elif [ -x /opt/local/bin/port ]; then             # Intel w/ MacPorts
	export PATH="/opt/local/bin:/opt/local/sbin:$PATH"
fi

if command -v fnm >/dev/null 2>&1; then
	eval "$(fnm env --use-on-cd --shell zsh)"
fi

export PATH=$XDG_BIN_HOME:$PATH
