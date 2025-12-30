# System Patterns

## Architecture
Dự án tuân theo kiến trúc Layered Architecture (3-tier) kết hợp MVC:
1. **Presentation Layer (Controller + View)**:
   - `Controller`: Xử lý HTTP request, gọi Service.
   - `View`: JSP hiển thị giao diện người dùng.
2. **Business Layer (Service)**:
   - Chứa logic nghiệp vụ.
   - Transaction Management (`@Transactional`).
3. **Data Access Layer (Repository)**:
   - Spring Data JPA interface tương tác với Database.

## Design Patterns
- **Repository Pattern**: Ẩn giấu logic truy xuất dữ liệu (`JpaRepository`).
- **DTO (Data Transfer Object)**: Sử dụng DTO cho request/response API để tách biệt với Entity (`MapStruct`).
- **Strategy Pattern**: (Ẩn) Trong việc xử lý các phương thức thanh toán.
- **Decorator Pattern**: Sử dụng SiteMesh để quản lý layout (Header, Footer, Sidebar).

## Folder Structure Convention
- `controller/`: Phân chia theo role (`admin`, `user`, `vendor`, `guest`, `common`).
- `service/`: Interface (`I...Service`) và Implementation (`impl/...ServiceImpl`).
- `entity/`: JPA Entities mapping với bảng DB.
- `dto/`: Request/Response objects.
- `repository/`: Data access interfaces.
- `config/`: Các class cấu hình (Security, VNPay, Web, WebSocket).
- `util/`: Tiện ích chung (SecurityUtils).

## Key Workflows
- **Authentication**: JWT filter xác thực request, lưu thông tin vào SecurityContext.
- **Payment Integration**:
  - Tạo URL thanh toán với chữ ký HMACSHA512.
  - Xử lý Callback từ VNPAY qua Controller riêng.
  - Cập nhật trạng thái đơn hàng dựa trên Response Code.
