# Auto-attach tmux for interactive SSH logins.
# Zed captures the environment with an interactive shell that has no terminal.
[ -t 0 ] || return 0
# Keep Zed terminals as plain shells.
[ -z "$ZED_TERM" ] || return 0
[ -n "$SSH_CONNECTION$SSH_TTY" ] || return 0
[ -z "$TMUX" ] || return 0
# herdr panes inherit SSH_* from the server's login; keep them as plain shells.
[ -z "$HERDR_ENV" ] || return 0
[ "${TMUX_AUTOATTACH:-1}" = 1 ] || return 0
case "${LC_ALL:-${LC_CTYPE:-$LANG}}" in
    *UTF-8*|*utf8*) ;;
    *) export LANG=C.UTF-8 ;;
esac
command -v tmux >/dev/null 2>&1 || return 0

if tmux has-session 2>/dev/null; then
    exec tmux attach-session
fi

exec tmux new-session
