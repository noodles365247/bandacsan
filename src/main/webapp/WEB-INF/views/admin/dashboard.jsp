<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<<<<<<< HEAD
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
    <h1 class="h2">Dashboard</h1>
    <div class="btn-toolbar mb-2 mb-md-0">
        <div class="btn-group me-2">
            <button type="button" class="btn btn-sm btn-outline-secondary">Share</button>
            <button type="button" class="btn btn-sm btn-outline-secondary">Export</button>
        </div>
        <button type="button" class="btn btn-sm btn-outline-secondary dropdown-toggle">
            <span data-feather="calendar"></span>
            This week
        </button>
    </div>
</div>

<div class="row row-cols-1 row-cols-md-2 row-cols-xl-4 g-4 mb-4">
    <!-- Total Users -->
    <div class="col">
        <div class="card h-100 border-start border-0 border-4 border-primary shadow-sm">
            <div class="card-body">
                <div class="d-flex align-items-center justify-content-between">
                    <div>
                        <p class="text-uppercase text-muted fw-bold mb-1">Total Users</p>
                        <h4 class="mb-0 fw-bold text-primary">${totalUsers}</h4>
                    </div>
                    <div class="text-primary fs-1 opacity-25">
                        <i class="bi bi-people-fill"></i>
                    </div>
=======
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
</head>
<body>
<div class="container-fluid mt-4">
    <h1 class="mb-4"><i class="bi bi-speedometer2"></i> Admin Dashboard</h1>
    <p class="text-muted mb-4">Chào mừng, <c:out value="${sessionScope.user != null ? sessionScope.user.username : 'Admin'}"/>! Đây là trang quản trị hệ thống.</p>

    <!-- Quick Stats -->
    <div class="row mb-4">
        <div class="col-md-3 mb-3">
            <div class="card text-white bg-primary">
                <div class="card-body">
                    <h5 class="card-title"><i class="bi bi-people"></i> Người dùng</h5>
                    <h3 class="mb-0">${not empty users ? fn:length(users) : 0}</h3>
                    <small>Tổng số người dùng</small>
                </div>
            </div>
        </div>
        <div class="col-md-3 mb-3">
            <div class="card text-white bg-success">
                <div class="card-body">
                    <h5 class="card-title"><i class="bi bi-tags"></i> Danh mục</h5>
                    <h3 class="mb-0">${not empty categories ? fn:length(categories) : 0}</h3>
                    <small>Tổng số danh mục</small>
                </div>
            </div>
        </div>
        <div class="col-md-3 mb-3">
            <div class="card text-white bg-warning">
                <div class="card-body">
                    <h5 class="card-title"><i class="bi bi-box-seam"></i> Sản phẩm</h5>
                    <h3 class="mb-0">-</h3>
                    <small>Chưa có dữ liệu</small>
                </div>
            </div>
        </div>
        <div class="col-md-3 mb-3">
            <div class="card text-white bg-info">
                <div class="card-body">
                    <h5 class="card-title"><i class="bi bi-shop"></i> Nhà bán</h5>
                    <h3 class="mb-0">-</h3>
                    <small>Chưa có dữ liệu</small>
>>>>>>> e9aaf993b6546e21cdf19c56b2a1407e6ae9e43f
                </div>
            </div>
        </div>
    </div>

<<<<<<< HEAD
    <!-- Total Products -->
    <div class="col">
        <div class="card h-100 border-start border-0 border-4 border-success shadow-sm">
            <div class="card-body">
                <div class="d-flex align-items-center justify-content-between">
                    <div>
                        <p class="text-uppercase text-muted fw-bold mb-1">Total Products</p>
                        <h4 class="mb-0 fw-bold text-success">${totalProducts}</h4>
                    </div>
                    <div class="text-success fs-1 opacity-25">
                        <i class="bi bi-box-seam-fill"></i>
                    </div>
=======
    <!-- Quick Actions -->
    <div class="card mb-4">
        <div class="card-header">
            <h5 class="mb-0"><i class="bi bi-lightning"></i> Thao tác nhanh</h5>
        </div>
        <div class="card-body">
            <div class="row">
                <div class="col-md-3 mb-3">
                    <a href="<c:url value='/admin/users'/>" class="btn btn-outline-primary w-100">
                        <i class="bi bi-people"></i><br>
                        Quản lý người dùng
                    </a>
                </div>
                <div class="col-md-3 mb-3">
                    <a href="<c:url value='/admin/categories'/>" class="btn btn-outline-success w-100">
                        <i class="bi bi-tags"></i><br>
                        Quản lý danh mục
                    </a>
                </div>
                <div class="col-md-3 mb-3">
                    <a href="<c:url value='/admin/products'/>" class="btn btn-outline-warning w-100">
                        <i class="bi bi-box-seam"></i><br>
                        Quản lý sản phẩm
                    </a>
                </div>
                <div class="col-md-3 mb-3">
                    <a href="<c:url value='/admin/vendors'/>" class="btn btn-outline-info w-100">
                        <i class="bi bi-shop"></i><br>
                        Quản lý nhà bán
                    </a>
>>>>>>> e9aaf993b6546e21cdf19c56b2a1407e6ae9e43f
                </div>
            </div>
        </div>
    </div>

<<<<<<< HEAD
    <!-- Total Orders -->
    <div class="col">
        <div class="card h-100 border-start border-0 border-4 border-warning shadow-sm">
            <div class="card-body">
                <div class="d-flex align-items-center justify-content-between">
                    <div>
                        <p class="text-uppercase text-muted fw-bold mb-1">Total Orders</p>
                        <h4 class="mb-0 fw-bold text-warning">${totalOrders}</h4>
                    </div>
                    <div class="text-warning fs-1 opacity-25">
                        <i class="bi bi-cart-fill"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Revenue -->
    <div class="col">
        <div class="card h-100 border-start border-0 border-4 border-danger shadow-sm">
            <div class="card-body">
                <div class="d-flex align-items-center justify-content-between">
                    <div>
                        <p class="text-uppercase text-muted fw-bold mb-1">Revenue</p>
                        <h4 class="mb-0 fw-bold text-danger">
                            <fmt:formatNumber value="${totalRevenue}" type="currency" currencySymbol="₫"/>
                        </h4>
                    </div>
                    <div class="text-danger fs-1 opacity-25">
                        <i class="bi bi-currency-dollar"></i>
                    </div>
                </div>
=======
    <!-- Categories List (nếu có) -->
    <c:if test="${not empty categories}">
        <div class="card mb-4">
            <div class="card-header d-flex justify-content-between align-items-center">
                <span><i class="bi bi-tags"></i> Danh mục sản phẩm</span>
                <a href="<c:url value='/admin/categories'/>" class="btn btn-success btn-sm">
                    <i class="bi bi-plus-circle"></i> Xem tất cả
                </a>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-bordered table-hover">
                        <thead class="table-light">
                        <tr>
                            <th>ID</th>
                            <th>Tên (Tiếng Việt)</th>
                            <th>Tên (Tiếng Anh)</th>
                            <th>Số sản phẩm</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="cat" items="${categories}" begin="0" end="4">
                            <tr>
                                <td>${cat.id}</td>
                                <td>${cat.nameVi != null ? cat.nameVi : '-'}</td>
                                <td>${cat.nameEn != null ? cat.nameEn : '-'}</td>
                                <td>-</td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </c:if>

    <!-- Empty State -->
    <c:if test="${empty categories && empty users}">
        <div class="card">
            <div class="card-body text-center py-5">
                <i class="bi bi-inbox" style="font-size: 4rem; color: #ccc;"></i>
                <h4 class="mt-3 text-muted">Chưa có dữ liệu</h4>
                <p class="text-muted">Bắt đầu quản lý hệ thống bằng cách thêm dữ liệu mới.</p>
>>>>>>> e9aaf993b6546e21cdf19c56b2a1407e6ae9e43f
            </div>
        </div>
    </c:if>
</div>
<<<<<<< HEAD

<div class="row">
    <!-- Chart Placeholder -->
    <div class="col-md-8 mb-4">
        <div class="card shadow-sm h-100">
            <div class="card-header bg-transparent fw-bold py-3">
                <i class="bi bi-bar-chart-line me-2"></i> Revenue Overview
            </div>
            <div class="card-body">
                <canvas id="revenueChart" width="100%" height="40"></canvas>
            </div>
        </div>
    </div>

    <!-- Recent Activity Placeholder -->
    <div class="col-md-4 mb-4">
        <div class="card shadow-sm h-100">
            <div class="card-header bg-transparent fw-bold py-3">
                <i class="bi bi-activity me-2"></i> Recent Activity
            </div>
            <div class="card-body">
                <ul class="list-group list-group-flush">
                    <li class="list-group-item d-flex justify-content-between align-items-center px-0">
                        New Order #1234
                        <span class="badge bg-primary rounded-pill">Just now</span>
                    </li>
                    <li class="list-group-item d-flex justify-content-between align-items-center px-0">
                        New User Registered
                        <span class="badge bg-secondary rounded-pill">5m ago</span>
                    </li>
                    <li class="list-group-item d-flex justify-content-between align-items-center px-0">
                        Product Out of Stock
                        <span class="badge bg-danger rounded-pill">1h ago</span>
                    </li>
                </ul>
            </div>
        </div>
    </div>
</div>

<!-- Chart.js -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    const ctx = document.getElementById('revenueChart');
    if (ctx) {
        // Prepare data from server
        const labels = [
            <c:forEach items="${revenueLabels}" var="label" varStatus="status">
                '${label}'${!status.last ? ',' : ''}
            </c:forEach>
        ];
        const data = [
            <c:forEach items="${revenueData}" var="value" varStatus="status">
                ${value}${!status.last ? ',' : ''}
            </c:forEach>
        ];

        new Chart(ctx, {
            type: 'line',
            data: {
                labels: labels,
                datasets: [{
                    label: 'Revenue (VNĐ)',
                    data: data,
                    lineTension: 0.3,
                    backgroundColor: 'rgba(0, 123, 255, 0.1)',
                    borderColor: '#007bff',
                    borderWidth: 3,
                    pointBackgroundColor: '#007bff',
                    pointBorderColor: '#fff',
                    pointHoverBackgroundColor: '#fff',
                    pointHoverBorderColor: '#007bff',
                    fill: true
                }]
            },
            options: {
                responsive: true,
                scales: {
                    y: {
                        beginAtZero: true,
                        ticks: {
                            callback: function(value, index, values) {
                                return new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(value);
                            }
                        }
                    }
                },
                plugins: {
                    legend: {
                        display: true,
                        position: 'top'
                    },
                    tooltip: {
                        callbacks: {
                            label: function(context) {
                                let label = context.dataset.label || '';
                                if (label) {
                                    label += ': ';
                                }
                                if (context.parsed.y !== null) {
                                    label += new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(context.parsed.y);
                                }
                                return label;
                            }
                        }
                    }
                }
            }
        });
    }
</script>
=======
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
>>>>>>> e9aaf993b6546e21cdf19c56b2a1407e6ae9e43f
