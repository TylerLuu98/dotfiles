# =============================================================================
# 20-abbr.fish — Interactive abbreviations (expand in-place for clean history)
# =============================================================================

status is-interactive; or return

# --- Core / Navigation ---
abbr -a c clear
abbr -a v nvim
abbr -a vi nvim
abbr -a vim nvim
abbr -a md 'mkdir -p'
abbr -a rm 'rm -I'
abbr -a cp 'cp -i'
abbr -a mv 'mv -i'
abbr -a df 'df -h'
abbr -a du 'du -h -d 1'
abbr -a path 'string join \n $PATH'
abbr -a myip 'curl -s ifconfig.me; echo'
abbr -a sysinfo fastfetch

# Override CachyOS unbounded tree alias with a sane depth limit
if type -q eza
    alias lt='eza -aT --level=2 --color=always --group-directories-first --icons=always'
    abbr -a lt3 'eza -aT --level=3 --color=always --group-directories-first --icons=always'
end

if type -q bat
    abbr -a cat 'bat --paging=never'
    abbr -a batp 'bat --plain'
end

# --- Git ---
abbr -a g git
abbr -a gs 'git status -sb'
abbr -a ga 'git add'
abbr -a gaa 'git add --all'
abbr -a gap 'git add -p'
abbr -a gc 'git commit'
abbr -a gcm --set-cursor=% 'git commit -m "%"'
abbr -a gca 'git commit --amend --no-edit'
abbr -a gcan 'git commit --amend'
abbr -a gp 'git push'
abbr -a gpf 'git push --force-with-lease'
abbr -a gpl 'git pull --rebase --autostash'
abbr -a gf 'git fetch --all --prune'
abbr -a gd 'git diff'
abbr -a gds 'git diff --staged'
abbr -a gco 'git checkout'
abbr -a gcb 'git checkout -b'
abbr -a gsw 'git switch'
abbr -a gswc 'git switch -c'
abbr -a gb 'git branch -vv'
abbr -a gbd 'git branch -d'
abbr -a grb 'git rebase'
abbr -a grbi 'git rebase -i'
abbr -a grbc 'git rebase --continue'
abbr -a grba 'git rebase --abort'
abbr -a gst 'git stash push -u'
abbr -a gstp 'git stash pop'
abbr -a gstl 'git stash list'
abbr -a gl 'git log --oneline --graph --decorate -n 20'
abbr -a gla 'git log --oneline --graph --decorate --all -n 30'
abbr -a gwip 'git add -A && git commit -m "wip: checkpoint" --no-verify'
abbr -a gunwip 'git reset --soft HEAD~1'

if type -q lazygit
    abbr -a lg lazygit
end

# --- GitHub CLI ---
if type -q gh
    abbr -a ghpr 'gh pr create --fill'
    abbr -a ghprv 'gh pr view --web'
    abbr -a ghprc 'gh pr checkout'
    abbr -a ghst 'gh pr status'
end

# --- Python ---
if type -q python3
    abbr -a py python3
    abbr -a venv 'python3 -m venv .venv && source .venv/bin/activate.fish'
    abbr -a va 'source .venv/bin/activate.fish'
    abbr -a vd deactivate
end

# --- Node / JS ---
if type -q npm
    abbr -a ni 'npm install'
    abbr -a nr 'npm run'
    abbr -a nd 'npm run dev'
    abbr -a nb 'npm run build'
    abbr -a nt 'npm test'
end

if type -q pnpm
    abbr -a pn pnpm
    abbr -a pni 'pnpm install'
    abbr -a pnd 'pnpm dev'
    abbr -a pnb 'pnpm build'
end

# --- Docker (loaded only if installed) ---
if type -q docker
    abbr -a d docker
    abbr -a dc 'docker compose'
    abbr -a dcu 'docker compose up -d'
    abbr -a dcd 'docker compose down'
    abbr -a dcl 'docker compose logs -f --tail=100'
    abbr -a dps 'docker ps --format "table {{.ID}}\t{{.Names}}\t{{.Status}}\t{{.Ports}}"'
    abbr -a dex 'docker exec -it'
    abbr -a dprune 'docker system prune -af --volumes'
end

# --- Kubernetes (loaded only if installed) ---
if type -q kubectl
    abbr -a k kubectl
    abbr -a kgp 'kubectl get pods'
    abbr -a kgs 'kubectl get svc'
    abbr -a kgn 'kubectl get nodes'
    abbr -a kl 'kubectl logs -f'
    abbr -a kd 'kubectl describe'
    abbr -a kex 'kubectl exec -it'
end

# --- Package Management (Arch / CachyOS) ---
if type -q paru
    abbr -a up 'paru -Syu'
    abbr -a pi 'paru -S'
    abbr -a pr 'paru -Rns'
    abbr -a pss 'paru -Ss'
    abbr -a pq 'pacman -Qs'
else if type -q pacman
    abbr -a up 'sudo pacman -Syu'
    abbr -a pi 'sudo pacman -S'
    abbr -a pr 'sudo pacman -Rns'
    abbr -a pss 'pacman -Ss'
    abbr -a pq 'pacman -Qs'
end

# --- Systemd & Logs ---
if type -q systemctl
    abbr -a sc 'sudo systemctl'
    abbr -a scs 'systemctl status'
    abbr -a scu 'systemctl --user'
    abbr -a scus 'systemctl --user status'
end

if type -q journalctl
    abbr -a jc 'journalctl -xeu'
    abbr -a jcu 'journalctl --user -xeu'
end

# --- CLI Utilities ---
if type -q tv
    abbr -a tvd 'tv dotfiles'
    abbr -a tvt 'tv text'
end

if type -q btop
    abbr -a top btop
end

if type -q micro
    abbr -a m micro
end

if type -q atuin
    abbr -a ats 'atuin sync'
end

# --- Pipeline / Anywhere abbreviations ---
abbr -a --position anywhere -- G '| rg'
abbr -a --position anywhere -- J '| jq .'
abbr -a --position anywhere -- L '| less'
abbr -a --position anywhere -- B '| bat'
abbr -a --position anywhere -- NE '2>/dev/null'
