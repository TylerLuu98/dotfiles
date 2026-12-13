function groot --description "Jump to the root directory of the current Git repository"
    set -l root (git rev-parse --show-toplevel 2>/dev/null)
    if test -n "$root"
        cd "$root"
    else
        echo "Not inside a Git repository." >&2
        return 1
    end
end
