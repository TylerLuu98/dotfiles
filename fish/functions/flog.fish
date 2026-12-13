function flog --description "Interactively browse Git commit history with diff preview"
    if not git rev-parse --is-inside-work-tree >/dev/null 2>&1
        echo "Not inside a Git repository." >&2
        return 1
    end

    git log --graph --color=always --format="%C(auto)%h%d %s %C(black)%C(bold)%cr" $argv \
        | fzf --ansi --no-sort --reverse --tiebreak=index \
              --header="Enter: view full commit | Ctrl-Y: copy hash" \
              --preview='git show --color=always $(echo {} | rg -o "[a-f0-9]{7,}" | head -n 1)' \
              --bind='enter:execute(git show --color=always $(echo {} | rg -o "[a-f0-9]{7,}" | head -n 1) | less -R)'
end
