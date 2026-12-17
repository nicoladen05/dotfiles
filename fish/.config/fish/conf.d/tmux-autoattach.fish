# Auto-attach tmux for interactive SSH logins.
# Do not intercept non-interactive SSH commands such as mosh-server startup.
status is-interactive; or return
# Zed captures the environment with an interactive shell that has no terminal.
isatty stdin; or return
# Keep Zed terminals as plain shells.
set -q ZED_TERM; and return

if not set -q SSH_CONNECTION; and not set -q SSH_TTY
    return
end
set -q TMUX; and return
# herdr panes inherit SSH_* from the server's login; keep them as plain shells.
set -q HERDR_ENV; and return
if set -q TMUX_AUTOATTACH; and test "$TMUX_AUTOATTACH" != 1
    return
end

set -l locale $LANG
set -q LC_CTYPE; and set locale $LC_CTYPE
set -q LC_ALL; and set locale $LC_ALL
string match -q -r 'UTF-8|utf8' -- "$locale"; or set -gx LANG C.UTF-8
type -q tmux; or return

if tmux has-session 2>/dev/null
    exec tmux attach-session
end

exec tmux new-session
