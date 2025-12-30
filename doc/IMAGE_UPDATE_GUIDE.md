# HƯỚNG DẪN CẬP NHẬT ẢNH SẢN PHẨM

Tài liệu này hướng dẫn chi tiết quy trình cập nhật hình ảnh cho sản phẩm trong hệ thống website Đặc sản quê hương.

## 1. Tìm kiếm và chọn lọc ảnh
*   **Nguồn ảnh**: Sử dụng ảnh chất lượng cao, rõ nét, không dính watermark của website khác.
*   **Kích thước**: Khuyến nghị tỷ lệ 1:1 (vuông) hoặc 4:3. Kích thước tối thiểu 800x800px để đảm bảo hiển thị đẹp trên trang chi tiết (zoom).
*   **Số lượng**: Mỗi sản phẩm cần tối thiểu **3 ảnh** để slide hoạt động hiệu quả.
    *   Ảnh 1: Ảnh đại diện (Thumbnail) - Hiển thị ở danh sách.
    *   Ảnh 2, 3...: Ảnh chi tiết các góc độ, bao bì, thành phẩm.

## 2. Chuẩn bị dữ liệu ảnh
Có 2 cách để lưu trữ ảnh trong hệ thống:

### Cách 1: Sử dụng URL ảnh từ Internet (Nhanh, dùng cho demo)
*   Copy đường dẫn trực tiếp của ảnh (đuôi .jpg, .png, .webp).
*   Ví dụ: `https://loremflickr.com/800/800/food?lock=1`

### Cách 2: Tải ảnh lên Server (Khuyên dùng cho production)
*   Lưu ảnh vào thư mục `src/main/resources/static/uploads/products/` hoặc cấu hình thư mục lưu trữ ngoài.
*   Đổi tên ảnh không dấu, không khoảng trắng (VD: `nem-chua-thanh-hoa-1.jpg`).

## 3. Cập nhật vào cơ sở dữ liệu
Hệ thống lưu trữ ảnh dưới dạng chuỗi JSON hoặc chuỗi đường dẫn phân cách.
Trong dự án hiện tại, bảng `products` có thể có bảng phụ `product_images` hoặc lưu trực tiếp.

**Quy tắc cập nhật**:
*   Cập nhật vào bảng `product_images` (nếu có) hoặc cột `images` trong bảng `products`.
*   Đảm bảo mỗi sản phẩm có ít nhất 3 record ảnh.

Ví dụ SQL Insert:
```sql
-- Xóa ảnh cũ của sản phẩm ID = 1
DELETE FROM product_images WHERE product_id = 1;

-- Thêm 3 ảnh mới
INSERT INTO product_images (product_id, image_url) VALUES 
(1, 'https://example.com/anh1.jpg'),
(1, 'https://example.com/anh2.jpg'),
(1, 'https://example.com/anh3.jpg');
```

## 4. Kiểm tra hiển thị trên Website
1.  Truy cập trang chi tiết sản phẩm: `http://localhost:8080/product/detail/{id}`
2.  **Kiểm tra Carousel (Slide)**:
    *   Ảnh chính hiển thị to, rõ.
    *   Danh sách ảnh nhỏ (thumbnail) hiển thị bên dưới.
    *   Bấm vào ảnh nhỏ -> Ảnh lớn thay đổi tương ứng.
    *   Nút Next/Prev hoạt động tốt.
3.  **Kiểm tra Animation**:
    *   Ảnh chuyển động mượt mà, không bị giật.
    *   Hiệu ứng fade hoặc slide đúng theo thư viện Bootstrap 5.

## 5. Xử lý lỗi thường gặp
*   **Ảnh bị lỗi (Broken Image)**: Kiểm tra lại đường dẫn URL. Nếu là ảnh local, kiểm tra xem đã build lại dự án (`target/classes/static/...`) chưa.
*   **Slide không chạy**: Kiểm tra Console (F12) xem có lỗi JavaScript không. Đảm bảo `bootstrap.bundle.min.js` đã được load.
*   **Ảnh bị méo**: Kiểm tra CSS `object-fit: cover;` đã được áp dụng cho thẻ `<img>` chưa.
