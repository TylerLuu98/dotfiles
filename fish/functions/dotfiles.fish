function dotfiles --description "Manage ~/.config bare dotfiles repository"
    /usr/bin/git --git-dir="$HOME/.config/.dotfiles" --work-tree="$HOME/.config" $argv
end
