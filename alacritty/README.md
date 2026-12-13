# Alacritty Terminal Configuration (Senior Developer Setup)

Cấu hình **Alacritty (`v0.17+`)** cho môi trường Linux / Wayland (KDE Plasma, CachyOS), tối ưu cho lập trình viên làm việc cường độ cao cùng **Fish Shell**, **Neovim**, **lazygit** và **fzf**.

---

## 1. Cấu trúc thư mục

```text
~/.config/alacritty/
├── alacritty.toml   # Toàn bộ cấu hình Alacritty (chuẩn TOML 0.17+)
└── README.md        # Tài liệu hướng dẫn sử dụng & tùy biến
```

---

## 2. Những điểm nổi bật trong cấu hình

- **Tự động nạp lại (`live_config_reload = true`):** Mọi chỉnh sửa trong `alacritty.toml` có hiệu lực ngay lập tức mà không cần tắt mở lại terminal.
- **Tích hợp sẵn Fish Shell:** Mở thẳng `/usr/bin/fish` làm shell mặc định.
- **Tương thích SSH tốt (`TERM = "xterm-256color"`):** Tránh lỗi `unknown terminal type: alacritty` khi SSH vào các server Linux không cài terminfo của Alacritty.
- **Màu sắc Obsidian + Chữ tương phản cao:**
  - Nền tối trung tính sâu (`#0e1014`, không ám tím) với độ mờ nhẹ (`opacity = 0.96`, `blur = true`).
  - Chữ trắng sáng (`#f8f8f2`) và bảng màu ANSI rực nét, đồng bộ hoàn toàn với cấu hình Fish / `bat` / `fzf`.
- **Font chữ lập trình (`JetBrainsMono Nerd Font`):**
  - Cỡ chữ `11.5`, giãn dòng nhẹ (`offset.y = 1`) giúp đọc code và log dài đỡ mỏi mắt.
  - Hỗ trợ đầy đủ icon Nerd Font cho `eza`, Pure prompt, `nvim`, `lazygit`.
- **Trải nghiệm làm việc mượt mà:**
  - Bộ đệm cuộn lớn (`50,000` dòng), tốc độ cuộn `3` dòng/nấc.
  - Tự động copy vào clipboard hệ thống ngay khi bôi đen (`save_to_clipboard = true`).
  - Tắt nháy màn hình chuông cảnh báo (`[bell] duration = 0`).
  - Tự động ẩn con trỏ chuột khi đang gõ (`hide_when_typing = true`).
  - Nhận diện & mở trực tiếp URL bằng chuột hoặc phím tắt `Ctrl + Shift + U`.

---

## 3. Bảng Phím Tắt (Keybindings)

| Phím tắt | Tác dụng | Ghi chú |
|---|---|---|
| `Ctrl + Shift + C` | Copy vùng chọn vào clipboard | Ngoài ra chỉ cần bôi đen cũng tự copy |
| `Ctrl + Shift + V` | Dán từ clipboard | — |
| `Ctrl + =` hoặc `Ctrl + +` | Phóng to cỡ chữ | — |
| `Ctrl + -` | Thu nhỏ cỡ chữ | — |
| `Ctrl + 0` | Đặt lại cỡ chữ mặc định (`11.5`) | — |
| `Ctrl + Shift + F` | Tìm kiếm text trong terminal (xuôi) | Nhấn `Enter` để nhảy kết quả tiếp theo |
| `Ctrl + Shift + B` | Tìm kiếm text trong terminal (ngược) | Rất tiện khi tra log lỗi phía trên |
| `Ctrl + Shift + Space` | Bật / tắt **Vi Mode** trong Alacritty | Dùng `h/j/k/l`, `w/b`, `g/G`, `v` (chọn), `y` (copy) không cần dùng chuột |
| `Ctrl + Shift + U` | Hiện gợi ý phím tắt để mở URL nhanh | Hoặc click trực tiếp vào link bằng chuột |
| `Ctrl + Shift + N` | Mở cửa sổ Alacritty mới cùng thư mục hiện tại | Tiện tách nhanh cửa sổ chạy server/test |
| `Ctrl + Shift + K` | Xóa sạch lịch sử cuộn (scrollback) | — |

---

## 4. Hướng dẫn tùy biến nhanh

Mở file `~/.config/alacritty/alacritty.toml` và chỉnh các thông số phổ biến sau (lưu lại là áp dụng ngay):

- **Tắt độ trong suốt (nền đặc 100%):**
  ```toml
  [window]
  opacity = 1.0
  ```
- **Đổi màu nền sang đen tuyền:**
  ```toml
  [colors.primary]
  background = "#000000"
  ```
- **Đổi cỡ chữ mặc định:**
  ```toml
  [font]
  size = 12.0
  ```
- **Ẩn thanh tiêu đề cửa sổ (khi dùng tiling WM như Hyprland/i3):**
  ```toml
  [window]
  decorations = "None"
  ```

---

## 5. Kiểm tra cấu hình & Cài trên máy mới

### Yêu cầu font
Đảm bảo máy đã cài **JetBrainsMono Nerd Font** (trên Arch / CachyOS):
```bash
sudo pacman -S ttf-jetbrains-mono-nerd
```

### Kiểm tra cú pháp sau khi chỉnh sửa
```bash
alacritty migrate --config-file ~/.config/alacritty/alacritty.toml --dry-run
```
Nếu không báo lỗi hoặc cảnh báo deprecated là cấu hình hợp lệ 100%.
