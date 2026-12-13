# =============================================================================
# 50-ssh-agent.fish — Reuse a single SSH agent across terminal sessions
# =============================================================================

status is-interactive; or return

if type -q keychain
    keychain --quiet --eval --agents ssh | source
else if type -q ssh-agent; and test -z "$SSH_AUTH_SOCK"
    set -l runtime_dir (test -n "$XDG_RUNTIME_DIR"; and echo "$XDG_RUNTIME_DIR"; or echo "/tmp")
    set -l sock "$runtime_dir/ssh-agent.socket"

    # Check if an agent is already listening on $sock (ssh-add returns 0 or 1 when alive, 2 when unreachable)
    set -l agent_alive 0
    if test -S "$sock"
        SSH_AUTH_SOCK="$sock" ssh-add -l >/dev/null 2>&1
        if test $status -ne 2
            set agent_alive 1
        end
    end

    if test $agent_alive -eq 0
        rm -f "$sock" 2>/dev/null
        ssh-agent -a "$sock" >/dev/null 2>&1
    end

    if test -S "$sock"
        set -gx SSH_AUTH_SOCK "$sock"
    end
end
