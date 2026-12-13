# CachyOS + KDE Plasma Dotfiles

Cấu hình đồng bộ cho các máy chạy **CachyOS (KDE Plasma)** bằng **Git Bare Repository** (`git-dir: ~/.config/.dotfiles`, `work-tree: ~/.config`).

## Thành phần đồng bộ

- **CLI / Dev:** `nvim`, `fish`, `kitty`, `alacritty`, `bat`, `git`, `lazygit`, `micro`, `ripgrep`, `television`, `gh`, `gh-dash`, `xkb`, `vnsnowkey`
- **KDE Plasma / GTK:** `kdeglobals`, `kglobalshortcutsrc`, `kwinrc`, `plasmashellrc`, `konsolerc`, `gtk-3.0`, `gtk-4.0`
- **Gói cài đặt & Script:** [`dotfiles-setup/`](./dotfiles-setup) (`install.sh`, `pkglist-repo.txt`, `pkglist-aur.txt`)

> **Bảo mật (đã loại trừ trong `.gitignore`):**
> `gh/hosts.yml`, `fish/config.local.fish`, `fish/fish_variables*`, `*.key`, `*.pem`, `*credentials*`, `kwinoutputconfig.json`.

---

## Cài đặt trên máy CachyOS mới

Chạy lệnh sau trên máy mới:

```bash
curl -fsSL https://raw.githubusercontent.com/TylerLuu98/dotfiles/main/dotfiles-setup/install.sh | bash -s -- https://github.com/TylerLuu98/dotfiles.git
```

Script sẽ tự động:
1. Clone bare repo vào `~/.config/.dotfiles`.
2. Backup các file mặc định bị trùng sang `~/.config-backup-<timestamp>/` rồi checkout toàn bộ config.
3. Hỏi cài các gói còn thiếu từ `pkglist-repo.txt` (`pacman`) và `pkglist-aur.txt` (`paru`).

Sau khi cài xong:
1. Đăng xuất và đăng nhập lại (hoặc khởi động lại Plasma) để áp dụng cấu hình KDE.
2. Đăng nhập lại GitHub CLI:
   ```bash
   gh auth login
   ```

---

## Sử dụng hằng ngày (Fish shell)

Hàm `dotfiles` đã được định nghĩa sẵn trong [`fish/functions/dotfiles.fish`](./fish/functions/dotfiles.fish):

```fish
# Xem file nào vừa thay đổi
dotfiles status
dotfiles diff

# Đẩy thay đổi lên GitHub
dotfiles add -u
dotfiles commit -m "update config"
dotfiles push

# Kéo thay đổi về máy khác
dotfiles pull
```

### Cập nhật lại danh sách phần mềm khi cài thêm app mới

```fish
pacman -Qqen > ~/.config/dotfiles-setup/pkglist-repo.txt
pacman -Qqem > ~/.config/dotfiles-setup/pkglist-aur.txt
dotfiles add dotfiles-setup/pkglist-repo.txt dotfiles-setup/pkglist-aur.txt
dotfiles commit -m "chore: update package lists"
dotfiles push
```
