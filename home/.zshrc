# generic
export EDITOR="zed --wait"
export HOMEBREW_NO_ENV_HINTS=1
export PROTO_HOME="$HOME/.proto"

# prompt (drop the user@host prefix that /etc/zshrc sets)
PROMPT='%1~ %# '

# claude code
export CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1
export DISABLE_ERROR_REPORTING=1

# context7
export CTX7_TELEMETRY_DISABLED=1

# navigation
alias ..="cd .."
alias g="cd ~/git"
alias ww="cd ~/git/work"
alias pp="cd ~/git/public"
alias ll="eza --long --all --header --icons --git --group-directories-first --time-style=relative"

# git
alias gs="git status"
alias gca="git add ."
alias gcan="git commit --amend --no-verify"
alias gcann="git commit --amend"
alias gp="git push"
alias gpf="git push --force-with-lease"
alias grm="git pull --rebase --autostash origin master"
alias grmm="git pull --rebase origin main"
alias gpr="git pull --rebase"
alias grc="git pull --continue"
alias gc="git checkout"
alias gcm="git switch master"
alias gcmm="git switch main"
alias lg="lazygit"
alias mr="glab mr view"

# tools
alias ze="zed ~/.zshrc"

# local overrides
source $HOME/.zshrc.local

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  ":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end
#

# android
export ANDROID_HOME="$HOME/Library/Android/sdk"
export PATH="$PATH:$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator"

export PATH=/opt/homebrew/bin:$PATH

# proto
eval "$(proto activate zsh)"

# Added by T3 Code
export PATH="$PATH:$HOME/.local/bin"
