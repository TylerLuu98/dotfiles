function frg --description "Live ripgrep + fzf code search that opens the matched file & line in nvim"
    set -l initial_query "$argv"
    set -l rg_prefix "rg --column --line-number --no-heading --color=always --smart-case"

    set -l selected (fzf --ansi --disabled --query "$initial_query" \
        --header="Live ripgrep search (Enter to open in $EDITOR)" \
        --bind "start:reload:$rg_prefix {q} || true" \
        --bind "change:reload:sleep 0.05; $rg_prefix {q} || true" \
        --delimiter : \
        --preview 'bat --color=always {1} --highlight-line {2}' \
        --preview-window 'up,60%,border-bottom,+{2}+3/3,~3')

    if test -n "$selected"
        set -l parts (string split -m 2 ':' -- "$selected")
        set -l file $parts[1]
        set -l line $parts[2]
        $EDITOR "+$line" "$file"
    end
end
