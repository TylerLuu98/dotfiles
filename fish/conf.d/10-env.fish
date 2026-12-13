# =============================================================================
# 10-env.fish — Environment variables, PATH, and CLI tool defaults
# =============================================================================

# --- Default editors & pagers ---
if type -q nvim
    set -gx EDITOR nvim
    set -gx VISUAL nvim
else if type -q vim
    set -gx EDITOR vim
    set -gx VISUAL vim
end

set -gx PAGER less
set -gx LESS "-R --mouse --wheel-lines=3 --quit-if-one-screen --no-init"

# --- XDG Base Directories ---
set -gx XDG_CONFIG_HOME "$HOME/.config"
set -gx XDG_DATA_HOME "$HOME/.local/share"
set -gx XDG_CACHE_HOME "$HOME/.cache"
set -gx XDG_STATE_HOME "$HOME/.local/state"

# --- Language / Toolchain Paths ---
set -gx GOPATH "$HOME/go"
set -gx CARGO_HOME "$HOME/.cargo"
set -gx BUN_INSTALL "$HOME/.bun"

# Deduplicated, session-scoped PATH additions (only existing dirs are added)
fish_add_path -gP \
    "$HOME/.local/bin" \
    "$HOME/bin" \
    "$CARGO_HOME/bin" \
    "$GOPATH/bin" \
    "$BUN_INSTALL/bin" \
    "$HOME/.npm-global/bin" \
    "$HOME/.local/share/pnpm"

# --- Bat & Ripgrep ---
set -gx BAT_THEME Dracula
set -gx BAT_STYLE "numbers,changes,header"
set -gx RIPGREP_CONFIG_PATH "$XDG_CONFIG_HOME/ripgrep/config"

# --- FZF (fuzzy finder) ---
if type -q fd
    set -gx FZF_DEFAULT_COMMAND "fd --type f --strip-cwd-prefix --hidden --follow --exclude .git"
    set -gx FZF_CTRL_T_COMMAND "$FZF_DEFAULT_COMMAND"
    set -gx FZF_ALT_C_COMMAND "fd --type d --strip-cwd-prefix --hidden --follow --exclude .git"
end

set -gx FZF_DEFAULT_OPTS " \
    --height=60% \
    --layout=reverse \
    --border=rounded \
    --info=inline-right \
    --marker='✓' \
    --pointer='❯' \
    --prompt='❯ ' \
    --color=fg:#f8f8f2,bg:-1,hl:#bd93f9 \
    --color=fg+:#ffffff,bg+:#262626,hl+:#50fa7b \
    --color=info:#ffb86c,prompt:#50fa7b,pointer:#ff79c6 \
    --color=marker:#ff79c6,spinner:#ffb86c,header:#8be9fd,border:#585858 \
    --bind='ctrl-/:toggle-preview' \
    --bind='ctrl-d:preview-half-page-down' \
    --bind='ctrl-u:preview-half-page-up'"

if type -q bat
    set -gx FZF_CTRL_T_OPTS "--preview 'bat --color=always --style=numbers --line-range=:300 {} 2>/dev/null || eza --tree --level=2 --color=always {}'"
end

if type -q eza
    set -gx FZF_ALT_C_OPTS "--preview 'eza --tree --level=2 --color=always --icons=always {}'"
end
