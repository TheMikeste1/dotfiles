#!/usr/bin/env zsh
# Keep history in memory only (never written to disk) without breaking Zsh internals
unset HISTFILE
export HISTSIZE=100
export SAVEHIST=0
unsetopt appendhistory sharehistory inc_append_history inc_append_history_time

# Prevent pagers from blocking output
export PAGER=cat
export GIT_PAGER=cat

# Minimal prompt (must be set BEFORE sourcing Kiro shell integration)
PROMPT='%~ %# '
RPROMPT=''

# Only time out when Zsh is actively waiting at an interactive prompt (ZLE)
TMOUT=120
TRAPALRM() {
  if zle; then
    exit 0
  fi
}

# Replaces [[ "$TERM_PROGRAM" == "kiro" ]] && . "$(kiro --locate-shell-integration-path zsh)"
shell_integration_path=
if [[ "$ON_WSL" == true ]]; then
  shell_integration_path="$(wslpath -u "$WINDOWS_USER_PROFILE"'\AppData\Local\Programs\Kiro\resources\app\out\vs\workbench\contrib\terminal\common\scripts\shellIntegration-rc.zsh')"
else
  shell_integration_path="$(kiro --locate-shell-integration-path zsh)"
fi

. <(dos2unix -q --to-stdout "$shell_integration_path")
