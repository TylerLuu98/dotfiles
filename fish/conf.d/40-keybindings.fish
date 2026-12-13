# =============================================================================
# 40-keybindings.fish — Ergonomic keybindings for senior developer workflow
# =============================================================================

status is-interactive; or return

# Uncomment to switch to Vi keybindings if preferred:
# set -g fish_key_bindings fish_vi_key_bindings

function fish_user_key_bindings
    # Preserve CachyOS bang-bang (!! and !$) expansion
    if functions -q __history_previous_command
        bind ! __history_previous_command
        bind '$' __history_previous_command_arguments
    end

    # Alt+S: Toggle `sudo` at the beginning of the current (or previous) command
    bind alt-s sudo_prepend

    # Alt+G: Open lazygit in current repo
    if type -q lazygit
        bind alt-g 'lazygit; commandline -f repaint'
    end

    # Alt+F: Interactive ripgrep + fzf -> open in nvim
    if type -q rg; and type -q fzf
        bind alt-f 'frg; commandline -f repaint'
    end

    # Alt+B: Interactive git branch switcher
    if type -q fzf
        bind alt-b 'fbr; commandline -f repaint'
    end
end

# Apply bindings for the current interactive session
fish_user_key_bindings
