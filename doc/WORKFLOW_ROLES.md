# QUY TRÌNH NGHIỆP VỤ & DANH SÁCH TRANG (SYSTEM WORKFLOWS & SITEMAP)

Tài liệu này mô tả chi tiết luồng hoạt động và danh sách các đường dẫn (URL) trong hệ thống website Đặc sản quê hương.

## 1. DANH SÁCH TRANG & QUYỀN TRUY CẬP (SITEMAP)

### 🌍 PUBLIC (Công khai - Không cần đăng nhập)
| URL | Mô tả | Controller | View (JSP) |
|-----|-------|------------|------------|
| `/` hoặc `/home` | Trang chủ | `HomeController` | `common/index` |
| `/products` | Danh sách sản phẩm (Tìm kiếm/Lọc) | `ProductController` (User Pkg) | `common/product-list` |
| `/product/detail/{id}` | Chi tiết sản phẩm | `ProductController` (User Pkg) | `common/product-detail` |
| `/culture` | Góc văn hóa | `HomeController` | `common/culture` |
| `/blog` | Danh sách bài viết | `GuestBlogController` | `common/blog-list` |
| `/blog/{id}` | Chi tiết bài viết | `GuestBlogController` | `common/blog-detail` |
| `/login` | Đăng nhập | `AuthController` | `common/login` |
| `/register` | Đăng ký | `AuthController` | `common/register` |
| `/forgot-password` | Quên mật khẩu | `ForgotPasswordController` | `common/forgot-password` |
| `/verify-otp` | Xác thực OTP | `ForgotPasswordController` | `common/verify-otp` |

### 👤 CUSTOMER / USER (Quyền: ROLE_USER, ROLE_CUSTOMER)
| URL | Mô tả | Method | Controller |
|-----|-------|--------|------------|
| `/user/profile` | Xem/Sửa thông tin cá nhân | GET, POST | `UserAccountController` |
| `/user/orders` | Lịch sử đơn hàng | GET | `UserOrderController` |
| `/user/orders/{id}` | Chi tiết đơn hàng | GET | `UserOrderController` |
| `/cart` | Xem giỏ hàng | GET | `CartController` |
| `/cart/add` | Thêm vào giỏ hàng | POST | `CartController` |
| `/cart/update` | Cập nhật giỏ hàng | POST | `CartController` |
| `/cart/remove/{id}` | Xóa khỏi giỏ hàng | GET | `CartController` |
| `/checkout` | Thanh toán | GET, POST | `CheckoutController` |
| `/checkout/success` | Thông báo đặt hàng thành công | GET | `CheckoutController` |
| `/rating/add` | Đánh giá sản phẩm (Quick) | POST | `UserRatingController` |
| `/user/ratings/add` | Đánh giá theo đơn hàng | POST | `RatingController` |

> **Lưu ý**: Tài khoản Admin (`ROLE_ADMIN`) hoặc Vendor (`ROLE_VENDOR`) có thể bị hạn chế truy cập một số trang mua hàng tùy cấu hình, nhưng Admin thường có quyền truy cập tất cả.

### 🏪 VENDOR (Quyền: ROLE_VENDOR)
| URL | Mô tả | Controller | View |
|-----|-------|------------|------|
| `/vendor/dashboard` | Thống kê doanh thu | `VendorPageController` | `vendor/vendor-dashboard` |
| `/vendor/products` | Quản lý sản phẩm | `VendorPageController` | `vendor/product-management` |
| `/vendor/orders` | Quản lý đơn hàng | `VendorPageController` | `vendor/order-management` |
| `/vendor/blog` | Quản lý bài viết | `VendorBlogController` | `vendor/blog/list` |
| `/vendor/shop` | Cấu hình cửa hàng | `VendorPageController` | `vendor/shop-management` |

### 🛡️ ADMIN (Quyền: ROLE_ADMIN)
| URL | Mô tả | Controller | View |
|-----|-------|------------|------|
| `/admin/dashboard` | Thống kê toàn hệ thống | `AdminDashboardController` | `admin/dashboard` |
| `/admin/users` | Quản lý người dùng (List) | `AdminUserController` | `admin/users/list` |
| `/admin/users/create` | Tạo người dùng mới | `AdminUserController` | `admin/users/create` |
| `/admin/users/edit/{username}` | Sửa người dùng | `AdminUserController` | `admin/users/edit` |
| `/admin/categories` | Quản lý danh mục | `AdminCategoryController` | `admin/category/list` |
| `/admin/videos` | Quản lý Video quảng bá | `AdminVideoController` | `admin/videos/list` |
| `/admin/posts` | Kiểm duyệt bài viết | `PostController` | `admin/post/list` |

---

## 2. QUY TRÌNH NGHIỆP VỤ (WORKFLOWS)

### 2.1. Khách vãng lai (Guest)
1. **Xem hàng**: Trang chủ -> Danh sách sản phẩm -> Chi tiết sản phẩm.
2. **Đăng ký/Đăng nhập**: Để thực hiện mua hàng.

### 2.2. Khách hàng (User)
1. **Mua hàng**: Thêm vào giỏ (`/cart/add`) -> Xem giỏ (`/cart`) -> Thanh toán (`/checkout`) -> Hoàn tất.
2. **Theo dõi đơn**: Vào `/user/orders` xem trạng thái.
3. **Đánh giá**: Khi đơn hàng thành công, vào chi tiết đơn hàng để đánh giá sản phẩm.

### 2.3. Người bán (Vendor)
1. **Đăng bán**: Vào `/vendor/products` -> Thêm mới sản phẩm (kèm ảnh).
2. **Xử lý đơn**: Vào `/vendor/orders` -> Duyệt đơn (`PROCESSING`) -> Giao hàng (`SHIPPING`) -> Hoàn thành (`DELIVERED`).
3. **Báo cáo**: Xem biểu đồ doanh thu tại Dashboard.

### 2.4. Quản trị viên (Admin)
1. **Quản lý User**: Khóa/Mở khóa tài khoản, reset mật khẩu.
2. **Quản lý Danh mục**: Thêm/Sửa/Xóa danh mục sản phẩm.
3. **Kiểm duyệt**: Xem các bài viết, video mới.

---

## 3. LƯU Ý KỸ THUẬT (TECHNICAL NOTES)

### ⚠️ Lỗi thường gặp (Troubleshooting)
1. **Whitelabel Error Page (Status 403)**:
   - **Nguyên nhân**: Truy cập vào trang không đúng quyền hạn (Ví dụ: Admin vào trang Giỏ hàng).
   - **Khắc phục**: Đăng xuất và đăng nhập đúng tài khoản (User để mua hàng, Admin để quản lý).

2. **Whitelabel Error Page (Status 405)**:
   - **Nguyên nhân**: Dùng sai phương thức (Ví dụ: Truy cập trực tiếp `/cart/add` bằng GET thay vì POST).
   - **Khắc phục**: Sử dụng nút bấm trên giao diện thay vì gõ URL.

3. **Lỗi hiển thị (CSS/JS)**:
   - **Nguyên nhân**: SiteMesh chưa exclude đúng hoặc file static không load được.
   - **Khắc phục**: Kiểm tra `CustomSiteMeshFilter.java` và đường dẫn `/static/**`.

4. **Lỗi JSP EL với Java Record**:
   - **Nguyên nhân**: Sử dụng `${user.admin}` với Java Record mà không có getter.
   - **Khắc phục**: Thêm method `isAdmin()` và `isActive()` vào `UserResponseDTO`.
