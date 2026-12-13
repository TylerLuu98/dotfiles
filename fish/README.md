# Fish Shell Configuration (Senior Developer Setup)

Cấu hình Fish Shell (`v4.x`) theo kiến trúc module hóa, ưu tiên tốc độ khởi động (**~35–40ms**), sạch sẽ, dễ bảo trì và đồng bộ giao diện **Dracula** (nền tối, chữ tương phản cao) trên toàn bộ `fish`, `bat` và `fzf`.

---

## 1. Kiến trúc & Cấu trúc thư mục

Fish tự động nạp các file trong `conf.d/*.fish` theo thứ tự bảng chữ cái **trước** `config.fish`, và chỉ nạp các hàm trong `functions/*.fish` khi được gọi (*lazy-loading*, không ảnh hưởng thời gian mở shell).

```text
~/.config/fish/
├── config.fish                     # Điểm vào chính, nạp config.local.fish (nếu có)
├── .gitignore                      # Loại trừ file nhạy cảm / trạng thái cục bộ khi push dotfiles
├── fish_plugins                    # Danh sách plugin quản lý bởi Fisher
├── conf.d/
│   ├── 00-base.fish                # Nạp cấu hình nền của CachyOS (nếu tồn tại)
│   ├── 10-env.fish                 # Biến môi trường, EDITOR, PATH, cấu hình bat & fzf (Dracula)
│   ├── 20-abbr.fish                # 60+ abbreviations (Git, CLI, Dev, Docker/K8s, pipelines)
│   ├── 30-integrations.fish        # Prompt (Pure + Transient), theme Dracula, zoxide, fzf, version managers
│   ├── 40-keybindings.fish         # Phím tắt tùy chỉnh + giữ nguyên bang-bang (!!, !$)
│   ├── 50-ssh-agent.fish           # Tự động dùng lại 1 SSH agent duy nhất qua socket
│   ├── autopair.fish               # (Plugin) Tự động đóng ngoặc/nháy
│   └── sponge.fish                 # (Plugin) Tự động xóa lệnh lỗi khỏi history
└── functions/
    ├── fish_should_add_to_history.fish  # Lọc secret & lệnh ngắn rác khỏi history (Fish 4)
    ├── frg.fish                    # Tìm code live (rg + fzf + bat) → mở đúng dòng trong nvim
    ├── fbr.fish                    # Chuyển nhánh Git tương tác kèm preview log
    ├── flog.fish                   # Duyệt lịch sử commit Git tương tác kèm diff preview
    ├── fkill.fish                  # Chọn nhiều tiến trình bằng fzf để kill
    ├── groot.fish                  # Nhảy về thư mục gốc của Git repo hiện tại
    ├── dotenv.fish                 # Nạp biến môi trường từ file .env vào shell hiện tại
    ├── mkcd.fish                   # Tạo thư mục (kể cả cha) và cd vào ngay
    ├── extract.fish                # Giải nén mọi định dạng phổ biến
    ├── ports.fish                  # Xem cổng TCP/UDP đang lắng nghe (ss -tulpn)
    ├── serve.fish                  # Mở nhanh HTTP server cục bộ tại thư mục hiện tại
    ├── reload.fish                 # Nạp lại Fish sạch sẽ (exec fish)
    └── sudo_prepend.fish           # Helper cho phím tắt Alt+S
```

---

## 2. Yêu cầu công cụ (CLI Tools)

Cấu hình tự động kiểm tra sự tồn tại (`type -q`) nên vẫn chạy an toàn ngay cả khi thiếu công cụ. Để dùng đầy đủ tính năng, nên cài:

- **Cốt lõi:** `fish` (>= 4.1), `fzf` (>= 0.48), `zoxide`, `fd`, `ripgrep` (`rg`), `bat`, `eza`, `neovim` (`nvim`)
- **Git & Dev:** `git`, `lazygit`, `gh` (GitHub CLI), `jq`, `python3`
- **Tùy chọn (tự động kích hoạt khi cài):** `docker`, `kubectl`, `pnpm`, `mise` / `fnm`, `direnv`, `keychain`

---

## 3. Bảng Phím Tắt (Keybindings)

| Phím tắt | Tác dụng | Ghi chú |
|---|---|---|
| `Ctrl + R` | Tìm kiếm lịch sử lệnh với `fzf` | Native `fzf --fish` |
| `Ctrl + T` | Tìm file đệ quy (`fd`) + preview nội dung (`bat`) | Chèn đường dẫn vào dòng lệnh |
| `Alt + C` | Nhảy nhanh vào thư mục con (`fd`) + preview cây thư mục (`eza`) | Tự động `cd` |
| `Shift + Tab` | Gợi ý hoàn thành nâng cao qua `fzf` | Native `fzf --fish` |
| `Alt + S` | Bật / tắt `sudo` ở đầu dòng lệnh hiện tại (hoặc lệnh vừa chạy) | Rất tiện khi quên `sudo` |
| `Alt + G` | Mở nhanh `lazygit` trong repo hiện tại | Thoát `lazygit` quay lại shell |
| `Alt + F` | Mở `frg` — tìm code live bằng `ripgrep` + `fzf` → mở đúng dòng trong `nvim` | Nhấn `Ctrl+/` để ẩn/hiện preview |
| `Alt + B` | Mở `fbr` — chọn và chuyển nhánh Git (local & remote) | Có preview 20 commit gần nhất |
| `!!` | Thay thế bằng toàn bộ lệnh vừa chạy trước đó | Kế thừa từ CachyOS |
| `!$` | Thay thế bằng tham số cuối của lệnh trước đó | Kế thừa từ CachyOS |
| `Ctrl + D` / `Ctrl + U` | Cuộn nửa trang xuống / lên trong cửa sổ preview của `fzf` | Cấu hình trong `FZF_DEFAULT_OPTS` |
| `Ctrl + /` | Bật / tắt khung preview trong `fzf` | Cấu hình trong `FZF_DEFAULT_OPTS` |

> **Chuyển sang Vi mode:** Mở `conf.d/40-keybindings.fish` và bỏ dấu `#` ở dòng `set -g fish_key_bindings fish_vi_key_bindings`.

---

## 4. Các hàm tiện ích (Autoload Functions)

| Lệnh | Cú pháp | Mô tả |
|---|---|---|
| `frg` | `frg [từ khóa]` | Tìm kiếm full-text live bằng `rg` + `fzf`, preview bằng `bat`, Enter mở thẳng vào `$EDITOR` đúng số dòng |
| `fbr` | `fbr` | Chọn nhánh Git (local + `origin/*`) qua `fzf`, tự động `git switch --track` với nhánh remote |
| `flog` | `flog [git log args]` | Duyệt đồ thị commit Git, xem diff ở khung preview, nhấn Enter để mở `git show \| less -R` |
| `fkill` | `fkill [SIGNAL]` | Chọn 1 hoặc nhiều process (`Tab` để chọn nhiều) và gửi tín hiệu (mặc định `TERM`, vd `fkill KILL`) |
| `groot` | `groot` | Nhảy tức thì về thư mục gốc của Git repository hiện tại |
| `dotenv` | `dotenv [file]` | Nạp biến môi trường từ `.env` (mặc định `.env`) vào shell hiện tại; bỏ qua comment và xử lý dấu nháy |
| `mkcd` | `mkcd <dir>` | `mkdir -p` và `cd` vào thư mục vừa tạo |
| `extract` | `extract <file...>` | Giải nén tự động `.tar.gz`, `.tar.xz`, `.tar.zst`, `.tar.bz2`, `.zip`, `.7z`, `.rar`, `.gz`, `.zst`... |
| `ports` | `ports [filter]` | Liệt kê các cổng TCP/UDP đang lắng nghe (`ss -tulpn`), có thể lọc theo tên/số cổng |
| `serve` | `serve [port]` | Chạy nhanh HTTP server cục bộ tại `127.0.0.1:<port>` (mặc định `8000`) |
| `reload` | `reload` | Khởi động lại phiên Fish (`exec fish`) để áp dụng cấu hình mới |

---

## 5. Abbreviations (Tự bung lệnh)

Cấu hình ưu tiên **`abbr`** thay vì `alias` để lệnh bung ra đầy đủ trên terminal và lịch sử (dễ đọc, dễ sửa, minh bạch khi chia sẻ màn hình).

### Điều hướng & Cơ bản
- `c` → `clear`, `v` / `vi` / `vim` → `nvim`, `md` → `mkdir -p`
- `cat` → `bat --paging=never`, `batp` → `bat --plain`
- `lt` → cây thư mục `eza` giới hạn 2 cấp, `lt3` → 3 cấp
- `path` → in từng đường dẫn trong `$PATH` trên 1 dòng
- `myip` → xem IP public, `sysinfo` → chạy `fastfetch` thủ công
- `rm` / `cp` / `mv` → thêm cờ hỏi xác nhận an toàn (`-I` / `-i`)

### Git & GitHub CLI
- `g` → `git`, `gs` → `git status -sb`, `lg` → `lazygit`
- `ga` / `gaa` / `gap` → `git add` / `--all` / `-p`
- `gc` / `gcm` → `git commit` / `git commit -m "|"` (con trỏ đặt sẵn trong ngoặc kép)
- `gca` / `gcan` → `git commit --amend --no-edit` / `--amend`
- `gp` / `gpf` / `gpl` / `gf` → `push` / `push --force-with-lease` / `pull --rebase --autostash` / `fetch --all --prune`
- `gd` / `gds` → `git diff` / `git diff --staged`
- `gsw` / `gswc` / `gco` / `gcb` / `gb` / `gbd` → thao tác nhánh
- `grb` / `grbi` / `grbc` / `grba` → thao tác rebase
- `gst` / `gstp` / `gstl` → thao tác stash
- `gl` / `gla` → đồ thị log gọn 20 / 30 commit
- `gwip` / `gunwip` → tạo commit tạm `wip: checkpoint` / hoàn tác mềm `HEAD~1`
- `ghpr` / `ghprv` / `ghprc` / `ghst` → tạo / xem web / checkout / xem trạng thái PR qua `gh`

### Python, Node, Docker, Kubernetes
- **Python:** `py`, `venv` (tạo `.venv` & kích hoạt), `va` (kích hoạt `.venv`), `vd` (`deactivate`)
- **Node / pnpm:** `ni`, `nr`, `nd`, `nb`, `nt` và `pn`, `pni`, `pnd`, `pnb`
- **Docker** *(tự bật khi có `docker`)*: `d`, `dc`, `dcu`, `dcd`, `dcl`, `dps`, `dex`, `dprune`
- **Kubernetes** *(tự bật khi có `kubectl`)*: `k`, `kgp`, `kgs`, `kgn`, `kl`, `kd`, `kex`

### Pipeline toàn cục (gõ ở bất kỳ vị trí nào trên dòng lệnh)
- `G` → `| rg`
- `J` → `| jq .`
- `L` → `| less`
- `B` → `| bat`
- `NE` → `2>/dev/null`

---

## 6. Giao diện, Bảo mật & Plugin

- **Theme Dracula (giữ nguyên nền terminal):** Giữ bảng chữ sáng tương phản cao của Dracula trên Fish, `bat` và `fzf`, nhưng dùng nền trong suốt (`bg:-1` cho `fzf`) và nền highlight xám trung tính (`#262626`) để ăn khớp với màu nền gốc của terminal bạn đang dùng.
- **Pure Prompt + Transient Prompt:**
  - Bật `fish_transient_prompt=1` để thu gọn các prompt cũ thành ký hiệu ngắn giúp cuộn terminal dễ nhìn.
  - Bật hiển thị mã lỗi (`pure_show_exit_status`), job nền (`pure_show_jobs`), số commit ahead/behind (`pure_show_numbered_git_indicator`) và đo thời gian lệnh từ 3 giây (`pure_threshold_command_duration=3`).
- **Lọc lịch sử thông minh (`fish_should_add_to_history`):**
  - Tự động loại bỏ lệnh chứa `TOKEN=`, `API_KEY=`, `PASSWORD=`, `SECRET=`, `Authorization: Bearer ...`, `--password` khỏi history.
  - Bỏ qua các lệnh ngắn lặp lại (`ls`, `ll`, `c`, `clear`, `pwd`, `exit`, `..`...).
  - *(Mẹo Fish)*: Bắt đầu bất kỳ lệnh nào bằng **1 dấu cách** để không lưu vào history.
- **SSH Agent (`conf.d/50-ssh-agent.fish`):**
  - Ưu tiên `keychain` nếu có cài; nếu không sẽ tự động khởi chạy và tái sử dụng một `ssh-agent` duy nhất qua `$XDG_RUNTIME_DIR/ssh-agent.socket`.
- **Plugins (quản lý bởi `fisher`):**
  - `jorgebucaran/autopair.fish` — tự động đóng cặp `""`, `''`, `()`, `[]`, `{}`.
  - `meaningful-ooo/sponge` — tự động dọn các lệnh chạy lỗi khỏi history sau khi bạn sửa xong.

---

## 7. Tùy biến riêng cho từng máy & Khôi phục trên máy mới

### Ghi đè cục bộ (không commit lên Git)
Tạo file `~/.config/fish/config.local.fish` để đặt biến môi trường riêng, token công việc hoặc alias nội bộ. File này đã nằm trong `.gitignore` và được `config.fish` tự động nạp sau cùng.

### Cài đặt trên máy mới
```fish
# 1. Clone repo vào ~/.config/fish
git clone <your-dotfiles-repo> ~/.config/fish

# 2. Cài lại các plugin từ file fish_plugins
curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source
fisher update

# 3. Nạp lại shell
exec fish
```
