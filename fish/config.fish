# =============================================================================
# config.fish — Entry point for Fish shell configuration
# =============================================================================
# Modular layout (auto-loaded in order before this file):
#   conf.d/00-base.fish         — CachyOS base defaults
#   conf.d/10-env.fish          — Environment variables, PATH, fzf/bat options
#   conf.d/20-abbr.fish         — Interactive abbreviations (git, dev, pipelines)
#   conf.d/30-integrations.fish — zoxide, fzf, transient prompt, version managers
#   conf.d/40-keybindings.fish  — Custom keybindings (Alt+S, Alt+G, Alt+F, Alt+B)
#   conf.d/50-ssh-agent.fish    — Reusable SSH agent across sessions
#   functions/*.fish            — Lazy-loaded developer utilities
#
# Put machine-specific secrets, work tokens, or local overrides in:
#   ~/.config/fish/config.local.fish  (kept separate from dotfiles/git)
# =============================================================================

if test -f "$__fish_config_dir/config.local.fish"
    source "$__fish_config_dir/config.local.fish"
end
