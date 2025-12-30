# Bandacsan - Website Quảng Bá & Kinh Doanh Đặc Sản Quê Hương

Chào mừng đến với dự án **Bandacsan**! Đây là ứng dụng web thương mại điện tử chuyên biệt, giúp kết nối người bán và người mua các sản phẩm đặc sản vùng miền.

## 1. Giới thiệu
Dự án được xây dựng dựa trên nền tảng **Java Spring Boot**, tuân thủ kiến trúc Layered Architecture và MVC. Hệ thống hỗ trợ đầy đủ các tính năng của một sàn TMĐT:
- **Người dùng**: Đăng ký/Đăng nhập, Xem sản phẩm, Giỏ hàng, Thanh toán (COD/VNPAY), Theo dõi đơn hàng, Đánh giá sản phẩm.
- **Người bán (Vendor)**: Quản lý cửa hàng, đăng sản phẩm, quản lý đơn hàng.
- **Admin**: Quản lý người dùng, kiểm duyệt nội dung, thống kê.

## 2. Yêu cầu hệ thống
Để chạy dự án, máy tính của bạn cần đáp ứng:
- **Java**: JDK 17 trở lên.
- **Maven**: 3.8.x trở lên.
- **Database**: MySQL 8.0 trở lên.
- **Hệ điều hành**: Windows, Linux, hoặc macOS.

## 3. Cài đặt
1.  **Clone repository**:
    ```bash
    git clone <repository-url>
    cd bandacsan
    ```

2.  **Cấu hình Database**:
    - Tạo database tên `dbdacsan` trong MySQL.
    - Mở file `src/main/resources/application.properties`.
    - Cập nhật `spring.datasource.username` và `spring.datasource.password` tương ứng với MySQL của bạn.

3.  **Cấu hình Email & VNPAY (Tùy chọn)**:
    - Để sử dụng tính năng gửi mail và thanh toán, cập nhật các biến môi trường hoặc sửa trực tiếp trong `application.properties`:
        - `spring.mail.username`, `spring.mail.password`
        - `vnpay.tmn_code`, `vnpay.hash_secret`

## 4. Cách chạy dự án

### Cách 1: Sử dụng Script tự động (Khuyên dùng)
Dự án cung cấp script tự động kiểm tra môi trường và khởi chạy.

**Trên Windows:**
Mở PowerShell và chạy:
```powershell
.\run.ps1
```
Script sẽ tự động:
1. Kiểm tra Java và Maven.
2. Cho phép bạn chọn chế độ chạy (Dev Mode, Build & Run, Test).
3. Khởi động server tại `http://localhost:8080`.

### Cách 2: Sử dụng Maven
```bash
mvn spring-boot:run
```

## 5. Kiến trúc hệ thống
Dự án sử dụng kiến trúc 3 tầng (3-Tier Architecture):

```mermaid
graph TD
    User[Client Browser] -->|HTTP Request| Controller
    subgraph "Application Server"
        Controller -->|DTO| Service
        Service -->|Entity| Repository
    end
    Repository -->|JPA/Hibernate| Database[(MySQL)]
```

- **Controller**: Tiếp nhận request, validate input, gọi Service.
- **Service**: Xử lý nghiệp vụ (Business Logic), Transaction.
- **Repository**: Giao tiếp với Database.

## 6. Các lệnh thường dùng
- **Clean & Build**: `mvn clean install`
- **Chạy Test**: `mvn test`
- **Chạy ứng dụng**: `mvn spring-boot:run`

## 7. Đóng góp
Chúng tôi hoan nghênh mọi đóng góp! Vui lòng:
1. Fork dự án.
2. Tạo nhánh tính năng (`git checkout -b feature/NewFeature`).
3. Commit thay đổi (`git commit -m 'Add NewFeature'`).
4. Push lên nhánh (`git push origin feature/NewFeature`).
5. Tạo Pull Request.

## 8. Liên hệ
Mọi thắc mắc xin liên hệ:
- **Email**: contact@bandacsan.vn
- **Website**: https://bandacsan.vn

---
*Say hi ANCNT!*
