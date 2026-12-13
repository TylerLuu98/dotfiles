# Lazygit Configuration

Cấu hình `lazygit` đồng bộ với **Alacritty + Fish + Neovim** (viền bo tròn, icon Nerd Font v3, màu nhấn tương phản cao trên nền trung tính, mở file bằng `nvim`).

## Mở nhanh
- Từ Fish shell: nhấn `Alt + G` hoặc gõ `lg`.

## Điểm nổi bật
- **Giao diện sạch & trực quan:** Nerd Font v3 icons, cây thư mục, mã hash trên từng nhánh, hiển thị số commit ahead/behind so với nhánh gốc (`arrowAndNumber`), tắt tip ngẫu nhiên và popup khởi động.
- **Tích hợp Neovim:** Nhấn `e` trên bất kỳ file nào để mở trực tiếp bằng `nvim` (`editPreset: nvim`).
- **Tự động đồng bộ nền:** `autoFetch` mỗi 60 giây, làm mới trạng thái mỗi 10 giây.

## Phím tắt hay dùng trong Lazygit

| Phím | Tác dụng |
|---|---|
| `1`..`5` | Chuyển nhanh giữa các khung (Status, Files, Branches, Commits, Stash) |
| `Space` | Stage / unstage file hoặc hunk |
| `a` | Stage / unstage toàn bộ file |
| `c` | Tạo commit mới (nhấn `C` để viết message trong `nvim`) |
| `A` | Amend commit gần nhất |
| `p` / `P` | Pull / Push |
| `e` | Mở file đang chọn trong `nvim` |
| `d` | Discard thay đổi |
| `s` / `S` | Stash thay đổi / xem tùy chọn stash |
| `r` | Rebase / đổi tên nhánh |
| `i` | Interactive rebase (từ khung Commits) |
| `/` | Tìm kiếm trong danh sách |
| `?` | Mở bảng trợ giúp đầy đủ phím tắt |
| `q` | Thoát Lazygit |
