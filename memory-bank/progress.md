# Progress Status

## Completed Features
- [x] Cấu trúc dự án cơ bản (Spring Boot, Maven).
- [x] Database Schema & JPA Entities.
- [x] Authentication & Authorization.
- [x] Quản lý Sản phẩm & Danh mục.
- [x] Giỏ hàng & Thanh toán (COD/VNPAY).
- [x] Đánh giá sản phẩm (Rating & Comment) + Dữ liệu Demo (20 ratings/sp).
- [x] Tìm kiếm & Lọc sản phẩm (Advanced Search).
- [x] Gợi ý sản phẩm tương tự (Similar Products).
- [x] Quản lý đơn hàng (User/Vendor view).
- [x] Trang chi tiết sản phẩm & Góc Văn Hóa.
- [x] Khắc phục lỗi giao diện & Whitelabel Error Page.
- [x] Insert dữ liệu Ratings mẫu vào database.
- [x] Kiểm tra & Đánh giá hệ thống (`EVALUATION.md`, `WORKFLOW_ROLES.md`).
- [x] **Khắc phục lỗi hiển thị CSS (Admin, Vendor, User Site).**
- [x] **Cập nhật SecurityConfig cho Static Resources.**
- [x] **Sửa lỗi Layout & Responsive trang chủ (Full-width Hero, Centered Content).**
- [x] **Sửa lỗi 500 trên trang danh sách sản phẩm và chi tiết sản phẩm.**
- [x] **Xác minh và sửa lỗi thiếu file CSS.**
- [x] **Hoàn thiện các trang Admin (Products, Vendors, Blogs, Orders).**
- [x] **Sửa lỗi hiển thị dữ liệu và ngày tháng trên Admin/User views.**
- [x] **Sửa lỗi truy cập thuộc tính Entity (Product Image/Name) trên trang Order Detail.**
- [x] **Sửa lỗi SiteMesh Decorator "No static resource WEB-INF/decorators/default".**
- [x] **Nâng cấp Admin Order: Cập nhật trạng thái nhanh & Xem chi tiết.**
- [x] **Tính năng "Remember Me" (Ghi nhớ đăng nhập).**
- [x] **Bổ sung trường Địa chỉ (Address) cho User Profile.**

## Pending / In Progress
- [ ] Real-time Chat giữa User và Vendor (đã có Controller/Model nhưng cần verify WebSocket).
- [ ] Unit Test độ phủ cao hơn.
- [ ] Triển khai CI/CD pipeline.

## Known Issues
- Login hiện tại chỉ hỗ trợ Username.
- Autocomplete chưa có debounce.
- Cần cấu hình SMTP/VNPAY thực tế.
