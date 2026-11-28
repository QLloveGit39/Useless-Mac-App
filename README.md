## 📦 Tải về & Cài đặt (Release `v1.0.0`)

- **Phiên bản phát hành:** `v1.0.0` — hỗ trợ **macOS 26.0 trở lên** (được build và kiểm thử trên **macOS 26.7.3**).
- Truy cập mục **[Releases](https://github.com/QLloveGit39/Useless-Mac-App/releases)** của repository để tải file cài đặt **`.dmg`**.
- Mở file `.dmg`, kéo ứng dụng vào thư mục `/Applications`, sau đó khởi chạy và cấp quyền cần thiết (như **Notifications** hoặc quyền phím nếu bản build yêu cầu). Nếu macOS chặn mở app chưa ký chứng chỉ chính thức, chuột phải chọn **Open** hoặc vào **System Settings → Privacy & Security**.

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
