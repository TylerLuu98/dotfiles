#!/usr/bin/env bash
set -euo pipefail

# Usage:
#   curl -fsSL <raw-url-to-install.sh> | bash -s -- <git-repo-url>
# Or after cloning manually:
#   ./install.sh <git-repo-url>

REPO_URL="${1:-}"
DOTFILES_DIR="$HOME/.config/.dotfiles"
WORK_TREE="$HOME/.config"
BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"

if [[ -z "$REPO_URL" ]]; then
  echo "Usage: $0 <git-repo-url>"
  exit 1
fi

if [[ -d "$DOTFILES_DIR" ]]; then
  echo "Existing bare repo found at $DOTFILES_DIR. Pulling latest..."
else
  git clone --bare "$REPO_URL" "$DOTFILES_DIR"
fi

dotfiles() {
  git --git-dir="$DOTFILES_DIR" --work-tree="$WORK_TREE" "$@"
}

dotfiles config --local status.showUntrackedFiles no

if ! dotfiles checkout 2>/dev/null; then
  echo "Backing up conflicting files to $BACKUP_DIR..."
  mkdir -p "$BACKUP_DIR"
  dotfiles checkout 2>&1 | grep -E "^\s+" | awk '{print $1}' | while read -r file; do
    mkdir -p "$BACKUP_DIR/$(dirname "$file")"
    mv "$WORK_TREE/$file" "$BACKUP_DIR/$file"
  done
  dotfiles checkout
fi

echo "Dotfiles checked out to $WORK_TREE."

SETUP_DIR="$WORK_TREE/dotfiles-setup"
if [[ -f "$SETUP_DIR/pkglist-repo.txt" ]]; then
  read -r -p "Install official repo packages from pkglist-repo.txt? [y/N] " ans </dev/tty || ans="n"
  if [[ "$ans" =~ ^[Yy]$ ]]; then
    sudo pacman -S --needed - < "$SETUP_DIR/pkglist-repo.txt"
  fi
fi

if [[ -f "$SETUP_DIR/pkglist-aur.txt" ]] && command -v paru >/dev/null 2>&1; then
  read -r -p "Install AUR packages from pkglist-aur.txt? [y/N] " ans </dev/tty || ans="n"
  if [[ "$ans" =~ ^[Yy]$ ]]; then
    paru -S --needed - < "$SETUP_DIR/pkglist-aur.txt"
  fi
fi

echo "Done! Remember to run 'gh auth login' on this machine (gh/hosts.yml is excluded for security)."
