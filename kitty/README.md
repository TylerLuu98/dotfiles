# Cấu hình Kitty Terminal (Kitty 0.51+)

Tài liệu ghi chú bộ cấu hình Kitty Terminal tối ưu cho **Linux / Wayland**, shell **Fish** và bộ gõ tiếng Việt (**IBus / Fcitx5**).

## 1. Cấu trúc thư mục `~/.config/kitty/`

- [`kitty.conf`](./kitty.conf) — File cấu hình chính (chia 12 mục, hỗ trợ code folding `# {{{ ... }}}`).
- [`current-theme.conf`](./current-theme.conf) — Bảng màu **Pure Black (OLED Dark)** nền đen tuyền (`#000000`), tách riêng để tương thích với `kitten themes`.
- [`README.md`](./README.md) — Tài liệu ghi chú cấu hình và bảng phím tắt.

---

## 2. Chi tiết các nhóm cấu hình

### Fonts & Hiển thị chữ
- **Font chính**: `JetBrainsMono Nerd Font` (cỡ `12.0`, giãn dòng `cell_height 110%`).
- **Ligatures**: `disable_ligatures cursor` — bật ligatures khi đọc code và tự tắt tại vị trí con trỏ để dễ chỉnh sửa ký tự.
- **Undercurl & Box drawing**: `undercurl_style thick-sparse` giúp hiển thị gạch chân sóng cho LSP/Neovim sắc nét.

### Con trỏ & Hiệu ứng
- **Kiểu con trỏ**: `block` (khối vuông mập, chuyển sang `hollow` khi mất focus), nhấp nháy mượt (`0.5 ease-in-out`, tự dừng sau `15s`).
- **Cursor trail**: `cursor_trail 3` (`decay 0.1 0.35`, `start_threshold 2`) tạo vệt chuyển động mượt khi nhảy con trỏ.

### Scrollback, Thanh cuộn & Cuộn mượt
- **Bộ nhớ cuộn**: `10.000` dòng trong RAM + `10MB` lịch sử mở rộng cho pager (`Ctrl+Shift+H`).
- **Thanh cuộn native**: `scrollbar scrolled`, cho phép kéo thả và click để nhảy vị trí.
- **Thanh tiến trình**: `progress_bar top` (hiện ở mép trên khi chạy các tiến trình hỗ trợ OSC 9;4).
- **Cuộn mượt**: Bật `pixel_scroll yes` và `momentum_scroll 0.96`.

### Chuột, URL & Clipboard
- **URL**: Tự động nhận diện (`detect_urls yes`), gạch chân khi hover, hiện địa chỉ đích (`show_hyperlink_targets always`).
- **Bảo vệ Paste**: `paste_actions quote-urls-at-prompt,confirm-if-large` và `strip_trailing_spaces smart`.
- **OSC 52 Clipboard**: Cho phép ứng dụng trong terminal (Neovim, tmux...) ghi/đọc clipboard an toàn (`clipboard_max_size 512`).

### Giao diện, Cửa sổ & Tab Bar
- **Kích thước & Padding**: Mở mặc định `120x34` ô (`remember_window_size no`), ẩn thanh tiêu đề (`hide_window_decorations yes`), padding `8 10`, viền bo góc `6px`, làm mờ chữ ở pane không focus (`inactive_text_alpha 0.82`).
- **Layouts**: `splits`, `tall`, `stack` (zoom), `fat`, `grid`.
- **Nền trong suốt**: `background_opacity 0.95`, `background_blur 20`, cho phép chỉnh động (`dynamic_background_opacity yes`).
- **Tab bar**: Đặt ở dưới (`bottom`), kiểu `powerline` (`slanted`), tự ẩn nếu chỉ có 1 tab (`tab_bar_min_tabs 2`), hiển thị số thứ tự, biểu tượng chuông/hoạt động, tiến trình `%` và ký hiệu `[Z]` khi đang zoom.

### Hiệu năng & Tích hợp hệ thống
- **Hiệu năng**: `repaint_delay 6`, `input_delay 2`, `sync_to_monitor yes`.
- **Chuông**: Tắt âm thanh (`enable_audio_bell no`), thay bằng biểu tượng `󰂚 ` trên tab và cảnh báo cửa sổ.
- **Tự động & Thông báo**:
  - `auto_reload_config 0.1`: tự nạp lại cấu hình ngay khi lưu file.
  - `notify_on_cmd_finish unfocused 10.0 notify`: gửi thông báo desktop khi lệnh chạy lâu (>10s) hoàn tất ở cửa sổ nền.
- **Remote control**: `allow_remote_control socket-only` qua abstract socket `unix:@kitty`.
- **Wayland & Tiếng Việt**: `wayland_enable_ime yes`.

---

## 3. Bảng phím tắt (`kitty_mod = Ctrl+Shift`)

### Quản lý Pane (Cửa sổ chia)
| Phím tắt | Chức năng |
| :--- | :--- |
| `Ctrl+Shift+Enter` | Chia pane tự động (giữ thư mục hiện tại) |
| `Ctrl+Alt+\` | Chia pane theo chiều dọc (`vsplit`) |
| `Ctrl+Alt+-` | Chia pane theo chiều ngang (`hsplit`) |
| `Ctrl+Shift+W` | Đóng pane hiện tại |
| `Ctrl+Alt+h/j/k/l` | Di chuyển giữa các pane |
| `Ctrl+Shift+M` | Zoom / bỏ zoom pane hiện tại (`stack` layout) |
| `Ctrl+Shift+R` | Bắt đầu resize pane |
| `Ctrl+Shift+L` | Chuyển đổi layout tiếp theo |
| `Ctrl+Shift+F7` / `Ctrl+Shift+F8` | Chọn nhanh pane bằng ký tự / Đổi chỗ pane |

### Quản lý Tab
| Phím tắt | Chức năng |
| :--- | :--- |
| `Ctrl+Shift+T` | Mở tab mới (giữ thư mục hiện tại) |
| `Ctrl+Shift+Q` | Đóng tab hiện tại |
| `Ctrl+Tab` / `Ctrl+Shift+Tab` hoặc `Ctrl+Shift+Trái/Phải` | Chuyển tab kế tiếp / trước đó |
| `Alt+1` .. `Alt+9` | Chuyển nhanh tới tab 1..9 |
| `Ctrl+Shift+.` / `Ctrl+Shift+,` | Di chuyển vị trí tab sang phải / trái |
| `Ctrl+Shift+Alt+T` | Đặt tên cho tab |

### Scrollback & Hints (Không cần chuột)
| Phím tắt | Chức năng |
| :--- | :--- |
| `Ctrl+Shift+Up` / `Ctrl+Shift+Down` | Cuộn lên / xuống 5 dòng (giống tốc độ con lăn chuột) |
| `Ctrl+Shift+H` | Mở toàn bộ lịch sử cuộn (scrollback pager) |
| `Ctrl+Shift+G` | Xem output của lệnh gần nhất |
| `Ctrl+Shift+Z` / `Ctrl+Shift+X` | Cuộn tới prompt trước / sau |
| `Ctrl+Shift+E` | Mở URL bằng hints trên bàn phím |
| `Ctrl+Shift+P` rồi `f` | Chọn đường dẫn file |
| `Ctrl+Shift+P` rồi `l` | Chọn cả dòng |
| `Ctrl+Shift+P` rồi `w` | Chọn từ |
| `Ctrl+Shift+P` rồi `h` | Chọn Git commit hash |
| `Ctrl+Shift+P` rồi `n` | Chọn dòng kèm số dòng (mở nhanh trong editor) |

### Cỡ chữ, Độ trong suốt & Tiện ích
| Phím tắt | Chức năng |
| :--- | :--- |
| `Ctrl+Shift+=` / `Ctrl+Shift+-` / `Ctrl+Shift+Backspace` | Tăng / Giảm / Reset cỡ chữ |
| `Ctrl+Shift+A` rồi `m` / `l` / `1` / `d` | Tăng / Giảm / Tắt trong suốt / Về mặc định |
| `Ctrl+Shift+F2` | Mở nhanh file `kitty.conf` để sửa |
| `Ctrl+Shift+F3` | Mở Command Palette |
| `Ctrl+Shift+F5` | Reload file config thủ công |
| `Ctrl+Shift+F6` | Xem thông tin Debug Config |
| `Ctrl+Shift+F11` | Bật/tắt toàn màn hình |
| `Ctrl+Shift+U` | Nhập ký tự Unicode / Emoji |
| `Ctrl+Shift+Delete` | Xóa sạch màn hình và reset terminal |

---

## 4. Mẹo tùy biến nhanh

- **Đổi theme màu trực quan**:
  ```fish
  kitten themes
  ```
- **Đổi font chữ trực quan**:
  ```fish
  kitten choose-fonts
  ```
- **Kiểm tra cấu hình đang chạy**: bấm `Ctrl+Shift+F6` hoặc chạy `kitty +runpy ...`.
