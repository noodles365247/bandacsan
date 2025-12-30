# 📘 MÔ TẢ ĐỀ TÀI DỰ ÁN

## Tên đề tài

**Xây dựng website quảng bá và kinh doanh đặc sản quê hương**

---

## 1. Giới thiệu chung

Trong bối cảnh chuyển đổi số và thương mại điện tử phát triển mạnh mẽ, việc quảng bá và kinh doanh các sản phẩm đặc sản quê hương thông qua nền tảng trực tuyến là nhu cầu thiết thực. Đề tài hướng tới việc xây dựng một website vừa có chức năng **giới thiệu – quảng bá sản phẩm**, vừa hỗ trợ **kinh doanh trực tuyến**, với các tính năng hiện đại như đánh giá sản phẩm, theo dõi đơn hàng, quản lý shop, blog văn hóa và chat thời gian thực giữa khách hàng và người bán.

---

## 2. Mục tiêu đề tài

* Xây dựng hệ thống website bán hàng đa vai trò (Guest, User, Vendor, Admin).
* Áp dụng kiến trúc web nhiều tầng, tách biệt rõ ràng giữa giao diện – xử lý nghiệp vụ – dữ liệu.
* Đảm bảo các yêu cầu về **logic nghiệp vụ, bảo mật, xác thực, phân quyền**.
* Cung cấp giao diện thân thiện, responsive, dễ sử dụng.
* Triển khai các chức năng nâng cao: đánh giá sản phẩm, blog giới thiệu văn hóa đặc sản, chat realtime và quản lý doanh thu nhà bán.

---

## 3. Công nghệ sử dụng

* **Backend**: Spring Boot, Spring MVC, Spring Data JPA
* **Bảo mật & xác thực**: Spring Security, JWT
* **Frontend**: JSP, Bootstrap CSS / Tailwind CSS / Ant Design CSS, SiteMesh 3
* **Cơ sở dữ liệu**: MySQL
* **Realtime**: WebSocket / Socket.IO cho chat thời gian thực
* **Khác**: Email Service (OTP), API thanh toán (VNPAY / MOMO dự kiến mở rộng)

---

## 4. Khảo sát hiện trạng và phân tích – thiết kế hệ thống

Nhóm đã thực hiện:
* Phân tích yêu cầu nghiệp vụ của hệ thống bán đặc sản trực tuyến.
* Xác định các tác nhân (Guest, User, Vendor, Admin) và vai trò.
* Xây dựng sơ đồ chức năng, luồng xử lý nghiệp vụ và phân quyền.
* Thiết kế cơ sở dữ liệu phù hợp với các chức năng cốt lõi và mở rộng.

---

## 5. Phân quyền và chức năng hệ thống

### 5.1. Chức năng chung

* Tìm kiếm và lọc sản phẩm theo danh mục, giá, đánh giá
* Đăng ký tài khoản (xác thực OTP qua Email)
* Đăng nhập, đăng xuất, quên mật khẩu
* Mật khẩu mã hóa, bảo mật bằng Spring Security

### 5.2. Guest

* Xem trang chủ và danh sách sản phẩm
* Xem chi tiết sản phẩm, hình ảnh, đánh giá
* Xem các bài blog về đặc sản và văn hóa vùng miền

### 5.3. User (Customer)

* Quản lý hồ sơ cá nhân và địa chỉ nhận hàng
* Giỏ hàng (lưu trữ trên database)
* Đặt hàng và thanh toán (COD, tích hợp VNPAY/MOMO sau)
* **🚚 Theo dõi trạng thái đơn hàng**: Pending → Processing → Shipping → Delivered / Cancelled
* **⭐ Đánh giá & bình luận sản phẩm đã mua** (số sao + nội dung tiếng Việt/Anh, thời gian tạo)
* Thêm sản phẩm vào danh sách yêu thích (dự kiến mở rộng)
* **🟢 Chat realtime với Vendor** thông qua phòng chat riêng
* Xem lịch sử đơn hàng và chi tiết

### 5.4. Vendor (Seller)

* Kế thừa toàn bộ chức năng của User
* **🏬 Đăng ký và quản lý shop** (tên cửa hàng, mô tả, địa chỉ, số điện thoại)
* Quản lý sản phẩm: thêm, sửa, xóa, quản lý tồn kho
* Quản lý hình ảnh sản phẩm (nhiều ảnh, ảnh chính)
* Xem và xử lý đơn hàng thuộc shop mình
* **🏬 Xem thống kê doanh thu** (bảng vendor_revenue ghi nhận doanh thu theo thời điểm)
* **🟢 Chat realtime với khách hàng** đã mua hoặc đang hỏi hàng
* **📰 Viết và đăng bài blog** giới thiệu sản phẩm, câu chuyện đặc sản, văn hóa vùng miền

### 5.5. Admin

* Quản lý người dùng và phân quyền
* Quản lý danh mục sản phẩm
* Quản lý sản phẩm toàn hệ thống (duyệt/khóa nếu cần)
* Theo dõi tổng quan đơn hàng, doanh thu các shop
* Quản lý nội dung blog (nếu cần duyệt)

### 5.6. Tính năng nổi bật đã triển khai (đồng bộ với CSDL)

| Tính năng                          | Mô tả                                                                 | Entity chính trong CSDL                  |
|------------------------------------|-----------------------------------------------------------------------|------------------------------------------|
| ⭐ Rating & Comment system         | Khách hàng đánh giá sản phẩm bằng sao và bình luận song ngữ           | `ratings` (stars, comment_vi/en, created_at, user_id, product_id) |
| 🚚 Order tracking                  | Theo dõi trạng thái đơn hàng với 5 trạng thái                         | `orders` (status enum: PENDING, PROCESSING, SHIPPING, DELIVERED, CANCELLED) |
| 🏬 Vendor Management              | Nhà bán đăng ký shop, quản lý sản phẩm, tồn kho, xem doanh thu        | `vendors`, `products`, `vendor_revenue`  |
| 📰 Blog system                     | Đăng bài viết về đặc sản, văn hóa, câu chuyện vùng miền (song ngữ)    | `blogs` (title/content vi/en, author_id), `blog_product` (liên kết blog - sản phẩm) |
| 🟢 Real-time chat                  | Chat trực tiếp giữa khách hàng và vendor                              | `chat_rooms`, `chat_messages`            |

---

## 6. Phân công và triển khai

* Mỗi thành viên được phân công phát triển các module theo vai trò và tính năng (User, Vendor, Blog, Chat, Rating...).
* Sử dụng một template giao diện thống nhất toàn hệ thống.
* Quản lý mã nguồn qua GitHub với lịch sử commit rõ ràng.

---

## 7. Báo cáo và tài liệu

* Mỗi thành viên viết báo cáo chi tiết về phần mình phụ trách (nghiệp vụ, luồng xử lý, bảo mật, kết quả).
* Đính kèm hướng dẫn triển khai và demo chức năng.

---

## 8. Tiêu chí đánh giá

| Nội dung đánh giá                                 | Điểm        |
| ------------------------------------------------- | ----------- |
| Quản lý & phân công, commit GitHub                | 1.0         |
| Đúng cấu trúc project (3-tier)                    | 0.5         |
| Logic, validation, security theo role             | 6.0         |
| Giao diện đẹp, responsive                         | 1.0         |
| Chức năng sáng tạo (JWT, chat realtime, blog, rating, revenue…) | 1.0         |
| Báo cáo & trả lời câu hỏi                         | 0.5         |
| **Tổng**                                          | **10 điểm** |

---

## 9. Kết luận

Đề tài đã thành công xây dựng một nền tảng thương mại điện tử đặc sản có đầy đủ các chức năng cốt lõi và một số tính năng nâng cao như hệ thống đánh giá, blog văn hóa, chat realtime và theo dõi đơn hàng chi tiết. Hệ thống có khả năng mở rộng cao, phù hợp để phát triển thành một sàn thương mại điện tử chuyên biệt về đặc sản quê hương trong tương lai.

---

### Mô tả Cơ sở dữ liệu (Database Schema) - Dự án "Website quảng bá và kinh doanh đặc sản quê hương"

Cơ sở dữ liệu được thiết kế trên **MySQL**, tên database: **dbdacsan**.  
Schema hiện tại (tính đến dump ngày 29/12/2025) bao gồm các bảng chính hỗ trợ đầy đủ các tính năng cốt lõi và một số tính năng nâng cao như đánh giá sản phẩm, blog, chat realtime, quản lý vendor và theo dõi đơn hàng.

Dưới đây là mô tả chi tiết từng bảng và mối quan hệ chính:

#### 1. `users` – Người dùng hệ thống
- **Mô tả**: Lưu thông tin tất cả người dùng (Customer, Vendor, Admin).
- **Các trường chính**:
  - `id` (PK, bigint)
  - `username`, `email`, `password` (mã hóa)
  - `role` (varchar): giá trị có thể là "USER", "VENDOR", "ADMIN"
- **Vai trò**: Cơ sở để phân quyền bằng Spring Security.

#### 2. `vendors` – Thông tin cửa hàng / người bán
- **Mô tả**: Thông tin chi tiết của Vendor (mỗi Vendor liên kết 1-1 với một User có role VENDOR).
- **Các trường chính**:
  - `id` (PK)
  - `store_name`, `description_vi`, `description_en`, `address`, `phone`
  - `user_id` (UNIQUE FK → users.id)
- **Mối quan hệ**: One-to-One với `users`.

#### 3. `categories` – Danh mục sản phẩm
- **Mô tả**: Danh mục đặc sản (ví dụ: Miền Bắc, Miền Trung, Trái cây, Bánh kẹo...).
- **Các trường**:
  - `id` (PK)
  - `name_vi`, `name_en`
- **Mối quan hệ**: Many-to-Many với `products` qua bảng trung gian `product_category`.

#### 4. `products` – Sản phẩm đặc sản
- **Mô tả**: Thông tin sản phẩm do Vendor đăng bán.
- **Các trường chính**:
  - `id` (PK)
  - `name_vi`, `name_en`, `description_vi`, `description_en`
  - `price`, `stock` (tồn kho)
  - `vendor_id` (FK → vendors.id)
- **Mối quan hệ**:
  - One-to-Many với `images`, `order_items`, `ratings`, `cart_items`
  - Many-to-Many với `categories` và `blogs`

#### 5. `images` – Hình ảnh sản phẩm
- **Mô tả**: Lưu nhiều hình ảnh cho mỗi sản phẩm.
- **Các trường**:
  - `id` (PK)
  - `url` (đường dẫn hình ảnh)
  - `main` (bit): true nếu là ảnh chính
  - `product_id` (FK → products.id)

#### 6. `cart` & `cart_items` – Giỏ hàng
- **Mô tả**: Giỏ hàng được lưu lâu dài trên database (không dùng session).
- `cart`:
  - `id` (PK)
  - `total_price`
  - `user_id` (UNIQUE FK → users.id)
- `cart_items`:
  - `id`, `quantity`
  - `cart_id` (FK), `product_id` (FK)

#### 7. `orders` – Đơn hàng
- **Mô tả**: Quản lý đơn hàng và theo dõi trạng thái.
- **Các trường chính**:
  - `id` (PK)
  - `status` (enum): **PENDING**, **PROCESSING**, **SHIPPING**, **DELIVERED**, **CANCELLED**
  - `total_amount`
  - `user_id` (FK)
- **Mối quan hệ**: One-to-Many với `order_items` và `payments`

#### 8. `order_items` – Chi tiết đơn hàng
- **Mô tả**: Các sản phẩm trong một đơn hàng.
- **Các trường**:
  - `id`, `quantity`, `price` (giá tại thời điểm mua)
  - `order_id` (FK), `product_id` (FK)

#### 9. `payments` – Thanh toán
- **Mô tả**: Thông tin thanh toán của đơn hàng (hiện tại hỗ trợ COD, chuẩn bị tích hợp VNPAY/MOMO).
- **Các trường**:
  - `id` (PK)
  - `method`, `status`, `transaction_id`
  - `order_id` (UNIQUE FK → orders.id)

#### 10. `ratings` – Đánh giá & bình luận sản phẩm
- **Mô tả**: Hệ thống đánh giá sao và bình luận song ngữ.
- **Các trường**:
  - `id` (PK)
  - `stars` (1-5)
  - `comment_vi`, `comment_en`
  - `created_at`
  - `product_id` (FK), `user_id` (FK)

#### 11. `blogs` – Blog giới thiệu đặc sản & văn hóa
- **Mô tả**: Bài viết về đặc sản, câu chuyện vùng miền, văn hóa ẩm thực (do Vendor hoặc Admin viết).
- **Các trường**:
  - `id` (PK)
  - `title_vi`, `title_en`, `content_vi`, `content_en`
  - `author_id` (FK → users.id)
- **Mối quan hệ**: Many-to-Many với `products` qua bảng `blog_product`

#### 12. `blog_product` – Liên kết Blog - Sản phẩm
- **Mô tả**: Một bài blog có thể giới thiệu nhiều sản phẩm và ngược lại.

#### 13. `chat_rooms` & `chat_messages` – Chat realtime
- **Mô tả**: Hỗ trợ chat trực tiếp giữa Customer và Vendor.
- `chat_rooms`:
  - `id` (PK)
  - `customer_id` (FK → users.id)
  - `vendor_id` (FK → vendors.id)
- `chat_messages`:
  - `id`, `message`, `timestamp`
  - `room_id` (FK), `sender_id` (FK → users.id)

#### 14. `vendor_revenue` – Doanh thu Vendor
- **Mô tả**: Theo dõi doanh thu từng lần ghi nhận của Vendor (dùng để thống kê).
- **Các trường**:
  - `id` (PK)
  - `amount`, `created_at`
  - `vendor_id` (FK)

#### Các bảng phụ / demo (có thể sẽ xóa sau)
- `posts`, `cardemo`: bảng thử nghiệm, không dùng trong hệ thống chính.

### Sơ đồ mối quan hệ chính (tóm tắt)
```
users (1) ── (1) vendors
users (1) ── (1) cart
users ── ratings ── products
users ── orders ── order_items ── products
users ── blogs
vendors ── products ── images
vendors ── chat_rooms ── chat_messages (cùng customers)
products ── categories (Many-to-Many)
products ── blogs (Many-to-Many)
```

### Điểm mạnh của thiết kế hiện tại
- Hỗ trợ đa ngôn ngữ (tiếng Việt - tiếng Anh) ở hầu hết entity chính.
- Phân quyền rõ ràng dựa trên `role` trong `users`.
- Giỏ hàng bền vững, theo dõi đơn hàng chi tiết.
- Đã triển khai đầy đủ 5 tính năng nổi bật: Rating, Order tracking, Vendor management, Blog, Real-time chat.