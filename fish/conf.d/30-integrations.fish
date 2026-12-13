# =============================================================================
# 30-integrations.fish — Interactive shell integrations & UX polish
# =============================================================================

status is-interactive; or return

# --- Fast, distraction-free startup (run `sysinfo` to invoke fastfetch manually) ---
function fish_greeting
end

# --- Fish 4.x Transient Prompt & Pure Prompt tuning ---
# Collapses previous prompts into a compact symbol for cleaner scrollback
set -g fish_transient_prompt 1
set -g pure_show_exit_status true
set -g pure_show_jobs true
set -g pure_show_numbered_git_indicator true
set -g pure_threshold_command_duration 3

# --- Theme (Dracula vivid text + transparent/neutral background; synced with bat & fzf) ---
# Stored cleanly via conf.d so fresh dotfiles clones get it automatically
if not contains -- "--theme=dracula" $fish_color_command
    fish_config theme choose "dracula" >/dev/null 2>&1
end
# Replace Dracula's purple-tinted highlight backgrounds with neutral dark gray
set -g fish_color_search_match --background=262626 --bold
set -g fish_color_selection --background=262626 --bold
set -g fish_pager_color_selected_background --background=262626

# --- Zoxide (smarter cd: use `z` and `zi`) ---
if type -q zoxide
    zoxide init fish | source
end

# --- FZF native Fish integration (Ctrl+R history, Ctrl+T files, Alt+C dirs) ---
if type -q fzf
    fzf --fish | source
end

# --- Optional version managers (auto-detected if installed later) ---
if type -q mise
    mise activate fish | source
else if type -q fnm
    fnm env --use-on-cd --shell fish | source
end

if type -q direnv
    direnv hook fish | source
end
