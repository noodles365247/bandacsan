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

## Pending / In Progress
- [ ] Tối ưu hóa giao diện Admin Dashboard (đang dùng template cơ bản).
- [ ] Real-time Chat giữa User và Vendor (đã có Controller/Model nhưng cần verify WebSocket).
- [ ] Unit Test độ phủ cao hơn.
- [ ] Triển khai CI/CD pipeline.

## Known Issues
- Login hiện tại chỉ hỗ trợ Username.
- Autocomplete chưa có debounce.
- Cần cấu hình SMTP/VNPAY thực tế.
