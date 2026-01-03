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

## Layout & CSS Strategy
- **Framework**: Bootstrap 5 (CDN) làm nền tảng CSS Framework.
- **Custom CSS**: `site.css` chứa các tùy chỉnh riêng, ghi đè Bootstrap khi cần.
- **Layout Structure**:
  - `main-decorator.jsp`: Layout chính bao gồm Header, Footer và thẻ `<main>` chứa nội dung (`<sitemesh:write property="body"/>`).
  - **Full-Width Sections**: Các trang (như `home.jsp`) sử dụng cấu trúc `<section class="w-100">` bao quanh `.container` để hỗ trợ background full-width trong khi nội dung vẫn được căn giữa.
  - **Responsive**: Sử dụng hệ thống Grid của Bootstrap. `.container` được cấu hình để responsive theo breakpoints mặc định của Bootstrap (loại bỏ `max-width` cố định).

## Folder Structure Convention
- `controller/`: Phân chia theo role (`admin`, `user`, `vendor`, `guest`, `common`).
- `service/`: Interface (`I...Service`) và Implementation (`impl/...ServiceImpl`).
- `entity/`: JPA Entities mapping với bảng DB.
- `dto/`: Request/Response objects.
- `repository/`: Data access interfaces.
- `config/`: Các class cấu hình (Security, VNPay, Web, WebSocket).
- `util/`: Tiện ích chung (SecurityUtils).

## Configuration Patterns
- **Resource Handling**:
  - `WebConfig` implements `WebMvcConfigurer` để cấu hình `ResourceHandlerRegistry` cho static resources (`/resources/**`).
  - `SecurityConfig` phải permitAll cho các static path.
- **Database Schema**:
  - Sử dụng `spring.jpa.hibernate.ddl-auto` để quản lý schema trong dev.

##44→## Key Workflows
45→- **Authentication**: 
46→  - JWT filter xác thực request, lưu thông tin vào SecurityContext.
47→  - **Remember Me**: Sử dụng Token-based Remember Me của Spring Security (7 ngày).
48→- **Payment Integration**:
49→  - Tạo URL thanh toán với chữ ký HMACSHA512.
  - Xử lý Callback từ VNPAY qua Controller riêng.
  - Cập nhật trạng thái đơn hàng dựa trên Response Code.
