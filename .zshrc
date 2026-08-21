eval "$(starship init zsh)"

# aliases
alias a="aws"
alias d="docker"
alias k='kubectl'
alias ll='ls -lah'
alias p="packer"
alias py="python3"
alias t="terraform"
alias kb="kubie"
alias update="bash ~/Documents/scripts/update.sh"
alias ssm="aws ssm start-session --target $1"

# sources
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh

#zsh-autocompletion
bindkey "^[[A" history-beginning-search-backward
bindkey "^[[B" history-beginning-search-forward

# iTerm2 Dynamic Text-Area Background Tint for Kube Contexts
_set_iterm_bg_by_kube_context() {
  if command -v kubectl >/dev/null 2>&1 && [ -f "$HOME/.kube/config" ]; then
    local current_context=$(kubectl config current-context 2>/dev/null)

    # 1. Check if the string explicitly contains "nonprod" FIRST
    if [[ "$current_context" =~ "nonprod" ]]; then
      # HARD RESET: Forces the text-area background back to your standard profile color
      echo -ne "\033]111\a"

    # 2. If it's not nonprod, safely check if it's a real prod cluster
    elif [[ "$current_context" =~ "prod" ]]; then
      # Set text-area background to your deep burgundy/red tint
      echo -ne "\033]11;#370a0a\a"

    # 3. For any other cluster string (dev, staging, blank context)
    else
      # HARD RESET
      echo -ne "\033]111\a"
    fi
  fi
}

# Execute the function before drawing each prompt line
if [ -n "$ZSH_VERSION" ]; then
  autoload -Uz add-zsh-hook
  add-zsh-hook precmd _set_iterm_bg_by_kube_context
elif [ -n "$BASH_VERSION" ]; then
  PROMPT_COMMAND="_set_iterm_bg_by_kube_context;$PROMPT_COMMAND"
fi
