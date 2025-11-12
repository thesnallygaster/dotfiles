case $- in
    *i*) ;;
      *) return;;
esac

HISTFILE=~/.zsh_history
HISTCONTROL=ignoreboth
HISTSIZE=10000000
SAVEHIST=10000000
setopt inc_append_history

case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

[[ -r ~/.zsh_aliases ]] && source ~/.zsh_aliases

autoload -Uz compinit
zstyle ':completion:*' menu select
zmodload zsh/complist
setopt COMPLETE_IN_WORD
compinit
_comp_options+=(globdots)

PROMPT='%F{red}[%F{yellow}%n%F{green}@%F{blue}%m %F{magenta}%~%F{red}] %f%% '

bindkey -v

bindkey '^[[Z' reverse-menu-complete
bindkey '^K' history-beginning-search-backward
bindkey '^J' history-beginning-search-forward

[[ -r ~/.config/aliasrc ]] && source ~/.config/aliasrc

case "$(uname)" in
    # linux
    Linux) [[ -r ~/.zshrc.linux ]] && source ~/.zshrc.linux;;
    # macos
    Darwin) [[ -r ~/.zshrc.macos ]] && source ~/.zshrc.macos;;
esac
# common
[[ -r ~/.zshrc.common ]] && source ~/.zshrc.common
# debian
[[ -r ~/.zshrc.debian ]] && source ~/.zshrc.debian
