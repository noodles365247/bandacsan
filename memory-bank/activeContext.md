# Active Context

## Current Focus
Đã hoàn tất việc nâng cấp chức năng người dùng (địa chỉ, ghi nhớ đăng nhập) và cải thiện trải nghiệm quản trị đơn hàng. Hệ thống hiện tại đã ổn định về mặt hiển thị và chức năng cốt lõi.

## Recent Changes
-   **User Features**:
    -   **Remember Me**: Kích hoạt tính năng ghi nhớ đăng nhập (7 ngày) trong `SecurityConfig` và `login.jsp`.
    -   **User Address**: Bổ sung trường `address` vào Entity `User`, DTOs, Service và giao diện cập nhật thông tin cá nhân (`profile.jsp`).
-   **Admin Enhancements**:
    -   **Order Management**: Cập nhật `AdminOrderController` và `list.jsp` cho phép cập nhật trạng thái đơn hàng nhanh (AJAX-like form submit) và xem chi tiết đơn hàng (mở tab mới).
    -   **Vendor Management**: Sửa lỗi `Property [user] not found` bằng cách làm phẳng DTO (`VendorResponseDTO.userFullname`).
-   **Bug Fixes**:
    -   **Order Detail**: Sửa lỗi hiển thị ngày tháng (parse trước khi format), truy cập danh sách ảnh sản phẩm, và xóa thẻ meta decorator không hợp lệ.
    -   **Date Formatting**: Áp dụng chuẩn `fmt:parseDate` cho các trường `LocalDateTime` trong JSP.

## Active Decisions
-   **Remember Me Strategy**: Sử dụng Token-based Remember Me của Spring Security với key cố định và thời hạn 7 ngày.
-   **DTO Flattening**: Tránh truy cập object lồng nhau quá sâu trong JSP (như `vendor.user.fullname`) bằng cách map ra trường phẳng (`vendor.userFullname`) trong DTO.
-   **User Address**: Lưu địa chỉ trực tiếp trong bảng `users` để đơn giản hóa luồng checkout (có thể mở rộng thành bảng Address riêng nếu cần nhiều địa chỉ sau này).

## Next Steps
-   Kiểm tra lại luồng Checkout xem đã tự động điền địa chỉ mới thêm chưa.
-   Rà soát lại toàn bộ các tính năng Admin để đảm bảo tính nhất quán.
-   Chuẩn bị dữ liệu demo cho phần Blog/Tin tức (nếu cần).
