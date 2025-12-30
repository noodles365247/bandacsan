<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>

<!DOCTYPE html>
<html>
<head>
    <title>${product.nameVi} - Đặc Sản Quê Hương</title>
</head>
<body>

<div class="container py-5">
    <!-- Breadcrumb -->
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="<c:url value='/'/>" class="text-decoration-none text-success">Trang chủ</a></li>
            <li class="breadcrumb-item"><a href="<c:url value='/products'/>" class="text-decoration-none text-success">Đặc sản</a></li>
            <li class="breadcrumb-item active" aria-current="page">${product.nameVi}</li>
        </ol>
    </nav>

    <div class="row">
        <!-- Product Images -->
        <div class="col-md-6 mb-4">
            <div id="productCarousel" class="carousel slide border rounded shadow-sm overflow-hidden" data-bs-ride="carousel">
                <div class="carousel-inner">
                    <c:choose>
                        <c:when test="${not empty product.imageUrls}">
                            <c:forEach var="img" items="${product.imageUrls}" varStatus="status">
                                <div class="carousel-item ${status.first ? 'active' : ''}">
                                    <img src="${img}" class="d-block w-100" alt="${product.nameVi}" style="height: 400px; object-fit: contain; background-color: #f8f9fa;">
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <div class="carousel-item active">
                                <img src="https://placehold.co/600x400?text=No+Image" class="d-block w-100" alt="No Image">
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
                <c:if test="${product.imageUrls.size() > 1}">
                    <button class="carousel-control-prev" type="button" data-bs-target="#productCarousel" data-bs-slide="prev">
                        <span class="carousel-control-prev-icon" aria-hidden="true" style="filter: invert(1);"></span>
                    </button>
                    <button class="carousel-control-next" type="button" data-bs-target="#productCarousel" data-bs-slide="next">
                        <span class="carousel-control-next-icon" aria-hidden="true" style="filter: invert(1);"></span>
                    </button>
                </c:if>
            </div>
            
            <!-- Thumbnails (Optional) -->
            <div class="row mt-2 g-2">
                <c:if test="${not empty product.imageUrls && product.imageUrls.size() > 1}">
                    <c:forEach var="img" items="${product.imageUrls}" varStatus="status">
                        <div class="col-3">
                            <img src="${img}" class="img-thumbnail cursor-pointer" onclick="bootstrap.Carousel.getOrCreateInstance(document.getElementById('productCarousel')).to(${status.index})" style="cursor: pointer; height: 80px; object-fit: cover; width: 100%;">
                        </div>
                    </c:forEach>
                </c:if>
            </div>
        </div>

        <!-- Product Info -->
        <div class="col-md-6">
            <h1 class="h2 mb-2">${product.nameVi}</h1>
            <p class="text-muted mb-3">
                Người bán: <a href="#" class="text-decoration-none fw-bold text-success">${product.vendorName}</a>
                <span class="mx-2">|</span>
                Tình trạng: <span class="badge bg-${product.stock > 0 ? 'success' : 'secondary'}">${product.stock > 0 ? 'Còn hàng' : 'Hết hàng'}</span>
            </p>
            
            <h3 class="text-danger fw-bold mb-4">
                <fmt:formatNumber value="${product.price}" type="currency" currencySymbol="₫"/>
            </h3>

            <p class="lead mb-4" style="font-size: 1rem;">
                ${product.descriptionVi}
            </p>

            <form action="<c:url value='/cart/add'/>" method="post" class="mb-4">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                <input type="hidden" name="productId" value="${product.id}" />
                
                <div class="d-flex align-items-center mb-3">
                    <label class="me-3 fw-bold">Số lượng:</label>
                    <div class="input-group" style="width: 140px;">
                        <button class="btn btn-outline-secondary" type="button" onclick="decreaseQty()">-</button>
                        <input type="number" class="form-control text-center" id="quantity" name="quantity" value="1" min="1" max="${product.stock}">
                        <button class="btn btn-outline-secondary" type="button" onclick="increaseQty()">+</button>
                    </div>
                </div>
                
                <div class="d-grid gap-2 d-md-flex">
                    <button class="btn btn-success btn-lg flex-grow-1" type="submit" ${product.stock <= 0 ? 'disabled' : ''}>
                        <i class="bi bi-cart-plus"></i> Thêm vào giỏ
                    </button>
                </div>
            </form>
        </div>
    </div>

    <!-- Similar Products -->
    <c:if test="${not empty similarProducts}">
        <div class="row mt-5">
            <h4 class="mb-4 border-bottom pb-2">Sản phẩm tương tự</h4>
            <div class="row row-cols-1 row-cols-md-3 g-4">
                <c:forEach var="simProduct" items="${similarProducts}">
                    <div class="col">
                        <div class="card h-100 border-0 shadow-sm product-card">
                            <c:choose>
                                <c:when test="${not empty simProduct.imageUrls}">
                                    <img src="${simProduct.imageUrls[0]}" class="card-img-top" alt="${simProduct.nameVi}" style="height: 200px; object-fit: cover;">
                                </c:when>
                                <c:otherwise>
                                    <img src="https://placehold.co/300x200?text=No+Image" class="card-img-top" alt="No Image" style="height: 200px; object-fit: cover;">
                                </c:otherwise>
                            </c:choose>
                            <div class="card-body">
                                <h5 class="card-title h6">
                                    <a href="<c:url value='/product/detail/${simProduct.id}'/>" class="text-decoration-none text-dark stretched-link">${simProduct.nameVi}</a>
                                </h5>
                                <p class="card-text text-success fw-bold mb-0">
                                    <fmt:formatNumber value="${simProduct.price}" type="currency" currencySymbol="₫"/>
                                </p>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </c:if>

    <!-- Ratings & Reviews -->
    <div class="row mt-5">
        <div class="col-12">
            <h4 class="mb-4 border-bottom pb-2">Đánh giá sản phẩm</h4>
            
            <div class="row">
                <!-- Summary -->
                <div class="col-md-4 mb-4">
                    <div class="card bg-light border-0 p-4 text-center">
                        <h1 class="display-4 fw-bold text-warning mb-0">
                            <fmt:formatNumber value="${averageRating != null ? averageRating : 0}" maxFractionDigits="1" minFractionDigits="1"/>
                        </h1>
                        <div class="text-warning mb-2">
                            <c:forEach begin="1" end="5" var="i">
                                <i class="bi ${i <= (averageRating != null ? averageRating : 0) ? 'bi-star-fill' : (i - (averageRating != null ? averageRating : 0) < 1 && i - (averageRating != null ? averageRating : 0) > 0 ? 'bi-star-half' : 'bi-star')}"></i>
                            </c:forEach>
                        </div>
                        <p class="text-muted mb-0">(${ratings != null ? ratings.size() : 0} đánh giá)</p>
                    </div>

                    <!-- Add Rating Form -->
                    <div class="mt-4 text-start">
                        <sec:authorize access="isAuthenticated()">
                            <h5 class="mb-3">Viết đánh giá của bạn</h5>
                            <form action="<c:url value='/rating/add'/>" method="post">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                <input type="hidden" name="productId" value="${product.id}" />
                                
                                <div class="mb-3">
                                    <label class="form-label">Đánh giá:</label>
                                    <div class="rating-stars">
                                        <div class="form-check form-check-inline">
                                            <input class="form-check-input" type="radio" name="stars" id="star5" value="5" checked>
                                            <label class="form-check-label text-warning" for="star5"><i class="bi bi-star-fill"></i> 5</label>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <input class="form-check-input" type="radio" name="stars" id="star4" value="4">
                                            <label class="form-check-label text-warning" for="star4"><i class="bi bi-star-fill"></i> 4</label>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <input class="form-check-input" type="radio" name="stars" id="star3" value="3">
                                            <label class="form-check-label text-warning" for="star3"><i class="bi bi-star-fill"></i> 3</label>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <input class="form-check-input" type="radio" name="stars" id="star2" value="2">
                                            <label class="form-check-label text-warning" for="star2"><i class="bi bi-star-fill"></i> 2</label>
                                        </div>
                                        <div class="form-check form-check-inline">
                                            <input class="form-check-input" type="radio" name="stars" id="star1" value="1">
                                            <label class="form-check-label text-warning" for="star1"><i class="bi bi-star-fill"></i> 1</label>
                                        </div>
                                    </div>
                                </div>
                                
                                <div class="mb-3">
                                    <label for="comment" class="form-label">Nhận xét:</label>
                                    <textarea class="form-control" id="comment" name="comment" rows="3" required placeholder="Chia sẻ cảm nhận của bạn về sản phẩm..."></textarea>
                                </div>
                                
                                <button type="submit" class="btn btn-success w-100">Gửi đánh giá</button>
                            </form>
                        </sec:authorize>
                        <sec:authorize access="!isAuthenticated()">
                            <div class="alert alert-warning">
                                Vui lòng <a href="<c:url value='/login'/>" class="alert-link">đăng nhập</a> để viết đánh giá.
                            </div>
                        </sec:authorize>
                    </div>
                </div>
                
                <!-- Review List -->
                <div class="col-md-8">
                    <c:choose>
                        <c:when test="${not empty ratings}">
                            <div style="max-height: 600px; overflow-y: auto;">
                                <c:forEach var="rating" items="${ratings}">
                                    <div class="card mb-3 border-0 shadow-sm">
                                        <div class="card-body">
                                            <div class="d-flex justify-content-between align-items-center mb-2">
                                                <div class="d-flex align-items-center">
                                                    <div class="bg-secondary text-white rounded-circle d-flex justify-content-center align-items-center me-3" style="width: 40px; height: 40px">
                                                        <span class="fw-bold">${rating.user.fullname.substring(0, 1).toUpperCase()}</span>
                                                    </div>
                                                    <div>
                                                        <h6 class="mb-0 fw-bold">${rating.user.fullname}</h6>
                                                        <small class="text-muted">
                                                            <fmt:formatDate value="${rating.date}" pattern="dd/MM/yyyy"/>
                                                        </small>
                                                    </div>
                                                </div>
                                                <div class="text-warning">
                                                    <c:forEach begin="1" end="5" var="i">
                                                        <i class="bi ${i <= rating.stars ? 'bi-star-fill' : 'bi-star'}"></i>
                                                    </c:forEach>
                                                </div>
                                            </div>
                                            <p class="card-text mb-0 bg-light p-3 rounded">
                                                ${rating.comment}
                                            </p>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="text-center py-5 text-muted">
                                <i class="bi bi-chat-square-text fs-1 d-block mb-3"></i>
                                <p>Chưa có đánh giá nào cho sản phẩm này.</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    function decreaseQty() {
        var input = document.getElementById('quantity');
        var value = parseInt(input.value);
        if (value > 1) {
            input.value = value - 1;
        }
    }

    function increaseQty() {
        var input = document.getElementById('quantity');
        var value = parseInt(input.value);
        var max = parseInt(input.getAttribute('max'));
        if (value < max) {
            input.value = value + 1;
        }
    }
</script>
</body>
</html>
