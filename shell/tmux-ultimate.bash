# tmux-ultimate shell integration. Safe for interactive bash only.
case $- in
  *i*) ;;
  *) return 0 2>/dev/null || exit 0 ;;
esac

export HISTCONTROL="${HISTCONTROL:-ignoreboth:erasedups}"
export HISTSIZE="${HISTSIZE:-50000}"
export HISTFILESIZE="${HISTFILESIZE:-100000}"
shopt -s histappend 2>/dev/null || true

__tmux_ultimate_prompt_command='history -a; history -n'
case ";${PROMPT_COMMAND:-};" in
  *";$__tmux_ultimate_prompt_command;"*) ;;
  *) PROMPT_COMMAND="${PROMPT_COMMAND:+$PROMPT_COMMAND; }$__tmux_ultimate_prompt_command" ;;
esac

if [ -n "${TMUX:-}" ] && command -v tmux >/dev/null 2>&1; then
  case ";${PROMPT_COMMAND:-};" in
    *"tmux rename-window"*) ;;
    *) PROMPT_COMMAND="${PROMPT_COMMAND:+$PROMPT_COMMAND; }tmux rename-window \"\${PWD##*/}\" >/dev/null 2>&1 || true" ;;
  esac
fi
