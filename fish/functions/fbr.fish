function fbr --description "Interactively switch Git branches (local & remote) with fzf"
    if not git rev-parse --is-inside-work-tree >/dev/null 2>&1
        echo "Not inside a Git repository." >&2
        return 1
    end

    set -l branch (git branch --all --sort=-committerdate --format='%(refname:short)' \
        | rg -v '^origin/HEAD$' \
        | fzf --header="Switch Git branch" \
              --preview='git log -n 20 --oneline --graph --color=always {}')

    if test -n "$branch"
        if string match -q 'origin/*' -- "$branch"
            git switch --track "$branch"
        else
            git switch "$branch"
        end
    end
end
