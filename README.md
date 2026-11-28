# Useless-Mac-App 🗑️

Phiên bản **macOS** (`v1.0.0`) thuộc dòng ứng dụng **J4Fun** (Just For Fun) — chức năng cốt lõi vẫn là cho phép bạn bấm thật nhiều lần vào một cái nút chỉ để... tự thoát chính ứng dụng đó.

---

## ✨ Tính năng nổi bật

- **Cơ chế thoát app độc lạ:** Bấm liên tục nhiều lần vào nút chính trên cửa sổ ứng dụng để kích hoạt thoát chính nó.
- **Tương tác thông báo (Notifications):** Gửi thông báo hệ thống trêu chọc, đếm số lần bấm hoặc phản hồi mỗi khi bạn thao tác.
- **Hỗ trợ khu vực tai thỏ / Dynamic Island-style HUD:** Hiển thị trạng thái, bộ đếm số lần bấm hoặc tiến trình tự hủy/thoát trực tiếp ngay trên khu vực tai thỏ / thanh trạng thái trên MacBook hỗ trợ hoặc cửa sổ HUD nổi tương đương.
- **Bắt sự kiện phím cứng / phím âm lượng:** Nhận tín hiệu từ các phím **Tăng / Giảm âm lượng** (hoặc phím media/âm lượng trên bàn phím Mac) để đếm lượt hoặc kích hoạt hiệu ứng trêu chọc.

---

## 📦 Tải về & Cài đặt (Release `v1.0.0`)

- **Phiên bản phát hành:** `v1.0.0` — hỗ trợ **macOS 26.0 trở lên** (được build và kiểm thử trên **macOS 26.7.3**).
- Truy cập mục **[Releases](https://github.com/QLloveGit39/Useless-Mac-App/releases)** của repository để tải gói ứng dụng (`.zip` hoặc `.dmg` chứa `Useless-Mac-App.app`).
- Kéo app vào thư mục `/Applications`, mở lên và cấp quyền cần thiết (như **Notifications** hoặc quyền lắng nghe sự kiện phím nếu bản build yêu cầu). Nếu macOS chặn mở app chưa ký chứng chỉ chính thức, chuột phải chọn **Open** hoặc kiểm tra trong **System Settings → Privacy & Security**.

---

## 🛠️ Hướng dẫn Build từ mã nguồn

Dự án được viết và biên dịch trực tiếp bằng **Xcode** trên **macOS 26.7.3**.

### Yêu cầu hệ thống
- Máy Mac hoặc Hackintosh chạy **macOS 26.0 trở lên** (khuyến nghị **macOS 26.7.3**).
- **Xcode** đã cài đặt đầy đủ **macOS 26 SDK** và Command Line Tools.

### Các bước thực hiện
1. **Clone repository:**
   ```bash
   git clone [https://github.com/QLloveGit39/Useless-Mac-App.git](https://github.com/QLloveGit39/Useless-Mac-App.git)
   cd Useless-Mac-App
