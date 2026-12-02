# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Omarchy environment, then its zsh options, aliases, functions and tool init
[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] && source /usr/share/omarchy/default/bash/env-bootstrap
source /usr/share/omarchy-zsh/shell/zoptions
source /usr/share/omarchy-zsh/shell/all

# Keep Omarchy's bash behaviour: omarchy-zsh's versions skip permission prompts
alias c='opencode --auto'
alias cx='printf "\033[2J\033[3J\033[H" && claude --permission-mode auto'
alias cy='codex --approve-for-me'
alias a='omarchy-agent --inline'
alias h='herdr'
alias mup='MISE_MINIMUM_RELEASE_AGE=0 mise up'

# Git
alias gs='git status'
alias ga='git add'
alias gall='git add -A'
alias gc='git commit'
alias gp='git push'
alias gt='git tag'
alias gb='git branch'
alias gco='git checkout'
alias gm='git merge'
alias gr='git rebase'

# Yadm
alias ys='yadm status'
alias ya='yadm add'
alias yall='yadm add -u'
alias yc='yadm commit'
alias ycm='yadm commit -m'
alias yp='yadm push'

# Editing
alias v='nvim'
alias vim='nvim'
alias eZ='nvim ~/.zshrc'
alias Z='source ~/.zshrc'

# Yazi
alias y='yazi'

# Eza
alias l='eza -al --group-directories-first --icons=auto'
alias la='eza -a --group-directories-first --icons=auto'

# Pick a dotfile / config file and edit it
ce() { local f; f=$(yadm list -a | sed "s|^|$HOME/|" | fzf) && $EDITOR "$f"; }
cce() { local f; f=$(fd . ~/.config --type f --type symlink --follow -H -d 2 | fzf) && $EDITOR "$f"; }

# fzf colors follow the Omarchy theme (.config/omarchy/themed/fzf.conf.tpl).
# fzf reads the file on every run, and fails if it is set but missing.
fzf_theme=~/.local/state/omarchy/current/theme/fzf.conf
[[ -r $fzf_theme ]] && export FZF_DEFAULT_OPTS_FILE=$fzf_theme
unset fzf_theme

# Vi mode. Switching keymap drops earlier bindings, so restore them.
bindkey -v
KEYTIMEOUT=1
source /usr/share/fzf/key-bindings.zsh
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward
bindkey '^[[Z' reverse-menu-complete
bindkey '^?' backward-delete-char
bindkey '^[^F' fzf-file-widget
bindkey '^[^L' fzf-git-log-widget
bindkey '^[^V' fzf-variables-widget

# Beam cursor in insert mode, underline in command mode
autoload -Uz add-zle-hook-widget add-zsh-hook
_cursor_shape() { [[ $KEYMAP == vicmd ]] && printf '\e[4 q' || printf '\e[6 q'; }
add-zle-hook-widget keymap-select _cursor_shape
add-zle-hook-widget line-init _cursor_shape
