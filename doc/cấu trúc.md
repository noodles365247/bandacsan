Đây là danh sách các file giao diện cần thiết và cấu trúc thư mục chuẩn để bạn triển khai dự án.



\### 1. Cấu trúc cây thư mục (Folder Structure)



Bạn nên đặt toàn bộ các file giao diện (JSP) và tài nguyên (CSS/JS) trong thư mục `src/main/webapp` hoặc `src/main/resources/META-INF/resources`. Dưới đây là cách tổ chức chuyên nghiệp:



```text

src/main/webapp/

├── assets/                    # Tài nguyên tĩnh

│   ├── css/                   # File style (style.css, tailwind.css)

│   ├── js/                    # File script (chat.js, order-tracking.js)

│   ├── images/                # Logo, banner, default-avatar

│   └── plugins/               # Thư viện ngoài (Bootstrap, FontAwesome)

├── WEB-INF/

│   ├── decorators/            # Cấu trúc SiteMesh 3

│   │   ├── main-decorator.jsp # Giao diện chung (Header/Footer)

│   │   └── admin-decorator.jsp# Giao diện cho Admin/Vendor

│   ├── views/                 # Nội dung chi tiết các trang

│   │   ├── common/            # Các trang dùng chung (Login, Register)

│   │   ├── guest/             # Trang cho khách vãng lai

│   │   ├── customer/          # Chức năng của User (Cart, Profile)

│   │   ├── vendor/            # Chức năng của người bán (Shop management)

│   │   └── admin/             # Chức năng của quản trị viên

│   └── web.xml                # Cấu hình SiteMesh và Servlet (nếu cần)

├── decorators.xml             # File cấu hình SiteMesh 3



```



---



\### 2. Danh sách các file giao diện cần tạo



Dưới đây là danh sách các file JSP quan trọng nhất chia theo phân quyền:



\#### A. Cấu trúc Layout (SiteMesh Decorators)



\* `main-decorator.jsp`: Chứa Header (menu), Footer và các thẻ `<sitemesh:write property='body'/>`.

\* `admin-decorator.jsp`: Chứa Sidebar quản lý và bảng điều khiển cho Admin/Vendor.



\#### B. Nhóm trang dùng chung (Guest \& Auth)



\* `index.jsp`: Trang chủ (Slider banner, sản phẩm mới, blog nổi bật).

\* `login.jsp`: Trang đăng nhập.

\* `register.jsp`: Trang đăng ký (có form nhập OTP email).

\* `product-list.jsp`: Danh sách đặc sản (có bộ lọc theo danh mục, giá).

\* `product-detail.jsp`: Chi tiết sản phẩm (hiển thị ảnh, rating và nút Chat).

\* `blog-list.jsp`: Danh sách bài viết văn hóa.

\* `blog-detail.jsp`: Nội dung bài viết (có danh sách sản phẩm liên quan).



\#### C. Nhóm trang cho Khách hàng (Customer)



\* `profile.jsp`: Quản lý thông tin cá nhân và địa chỉ.

\* `cart.jsp`: Giỏ hàng (điều chỉnh số lượng, xóa sản phẩm).

\* `checkout.jsp`: Trang thanh toán (chọn phương thức COD/VNPAY).

\* `order-history.jsp`: Lịch sử đơn hàng.

\* `order-tracking.jsp`: Theo dõi trạng thái đơn hàng (Timeline 5 bước).

\* `chat-customer.jsp`: Cửa sổ chat với Vendor.



\#### D. Nhóm trang cho Người bán (Vendor)



\* `vendor-dashboard.jsp`: Thống kê doanh thu (Vendor Revenue).

\* `shop-management.jsp`: Chỉnh sửa thông tin cửa hàng.

\* `product-management.jsp`: Danh sách sản phẩm của shop (Thêm/Sửa/Xóa).

\* `order-management.jsp`: Danh sách đơn hàng cần xử lý (Duyệt/Giao hàng).

\* `blog-editor.jsp`: Viết bài blog giới thiệu đặc sản.

\* `chat-vendor.jsp`: Giao diện quản lý các tin nhắn từ khách.



\#### E. Nhóm trang cho Quản trị viên (Admin)



\* `admin-dashboard.jsp`: Tổng quan toàn hệ thống.

\* `user-management.jsp`: Quản lý tài khoản và phân quyền Role.

\* `category-management.jsp`: Thêm/sửa danh mục vùng miền.

\* `content-moderation.jsp`: Duyệt sản phẩm và bài viết blog.



---

