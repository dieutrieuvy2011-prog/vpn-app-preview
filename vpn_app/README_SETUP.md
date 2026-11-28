# Secure VPN — bản xem trước giao diện Android

Đây là dự án Flutter đã được chỉnh để ưu tiên build APK cài đặt và mở giao diện.

## Quan trọng
- Bản này CHỈ là bản xem trước giao diện.
- Nút nguồn không kết nối VPN thật; ứng dụng sẽ hiện thông báo để tránh gây hiểu nhầm.
- Máy chủ Singapore/Nhật Bản/Hoa Kỳ là dữ liệu minh họa (`example.com`).
- Chưa có cấu hình WireGuard, máy chủ VPN, khóa client hoặc khóa ký phát hành.

## Cách tạo APK bằng GitHub Actions (có thể thao tác trên điện thoại)

1. Đăng nhập GitHub và tạo repository mới, ví dụ `vpn-app-preview`.
2. Giải nén ZIP này trên điện thoại. Nếu trình quản lý tệp không giải nén được, dùng ứng dụng giải nén ZIP bất kỳ.
3. Trong repository GitHub, chọn **Add file → Upload files**.
4. Tải lên toàn bộ nội dung bên trong thư mục `vpn_app` (bao gồm thư mục `.github`; bật hiển thị tệp ẩn nếu cần).
5. Commit các tệp lên nhánh `main`.
6. Mở tab **Actions** của repository.
7. Chọn workflow **Build Android APK**, nhấn **Run workflow** nếu workflow chưa tự chạy.
8. Chờ workflow hoàn tất màu xanh. Mở lần chạy mới nhất, kéo xuống **Artifacts**, tải `secure-vpn-preview-apk`.
9. Giải nén artifact đã tải để lấy `app-debug.apk`, sau đó mở file APK và cho phép cài ứng dụng từ nguồn này nếu Android hỏi.

Workflow tự tạo bộ khung Android đầy đủ, cài dependencies và build APK debug. Không cần cài Android Studio trên điện thoại.

## Nếu chỉ muốn đổi tên ứng dụng
Tên hiển thị hiện tại là `Secure VPN` trong `lib/main.dart` và Android label sẽ được tạo theo tên dự án; có thể chỉnh sau khi build chạy thành công.
