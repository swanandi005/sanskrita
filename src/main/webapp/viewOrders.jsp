 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="com.code.dao.OrderDAO, com.code.entity.Order, java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>View Orders - Sanskrita Admin</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
    /* === Theme Variables & Base Styles === */
    :root {
        --primary-dark: #0d1440;
        --primary: #1a237e;
        --primary-light: #283593;
        --primary-lighter: #303f9f;
        --accent: #3d5afe;
        --accent-light: #536dfe;
        --text-light: #e8eaf6;
        --text-muted: #9fa8da;
        --card-bg: rgba(255, 255, 255, 0.95);
        --sidebar-width: 260px;
        --navbar-height: 70px;
        --transition-speed: 0.3s;
    }

    * { margin: 0; padding: 0; box-sizing: border-box; }
    body {
        font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
        background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%);
        min-height: 100vh;
        color: #333;
        line-height: 1.6;
    }

    /* === Navbar === */
    .navbar-custom {
        background: linear-gradient(135deg, var(--primary-dark) 0%, var(--primary) 100%);
        height: var(--navbar-height);
        box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        padding: 0 1.5rem;
        backdrop-filter: blur(10px);
        z-index: 1030;
    }
    .navbar-custom .navbar-brand { color: #fff; font-weight: 700; font-size:1.5rem; display:flex; align-items:center; }
    .navbar-custom .navbar-brand i { margin-right: 10px; font-size:1.5rem; }
    .navbar-custom .nav-link { color: var(--text-light); font-weight:500; padding:0.5rem 1rem; border-radius:8px; transition: all var(--transition-speed); display:flex; align-items:center; }
    .navbar-custom .nav-link i { margin-right:8px; }
    .navbar-custom .nav-link:hover { background: rgba(255,255,255,0.1); color:#fff; transform: translateY(-2px); }

    .navbar-toggler { border:none; padding:0.25rem 0.5rem; }
    .navbar-toggler:focus { box-shadow:none; }
    .navbar-toggler-icon { background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 30 30'%3e%3cpath stroke='rgba%28255, 255, 255, 1%29' stroke-linecap='round' stroke-miterlimit='10' stroke-width='2' d='M4 7h22M4 15h22M4 23h22'/%3e%3c/svg%3e"); }

    /* === Sidebar === */
    .sidebar {
        width: var(--sidebar-width);
        height: calc(100vh - var(--navbar-height));
        background: linear-gradient(180deg, var(--primary-dark) 0%, var(--primary) 100%);
        color:#fff;
        position: fixed;
        top: var(--navbar-height);
        left:0;
        padding:2rem 0;
        box-shadow:5px 0 15px rgba(0,0,0,0.05);
        overflow-y:auto;
        transition: all var(--transition-speed);
        z-index:1020;
    }
    .sidebar-header { text-align:center; margin-bottom:2rem; padding:0 1.5rem; }
    .sidebar-header h4 { font-weight:600; font-size:1.3rem; margin-bottom:0.5rem; }
    .sidebar-header p { font-size:0.85rem; color: var(--text-muted); }
    .sidebar-menu { list-style:none; padding:0; }
    .sidebar-menu li { margin-bottom:0.5rem; padding:0 1rem; }
    .sidebar-menu a { display:flex; align-items:center; padding:0.85rem 1.2rem; color:var(--text-light); text-decoration:none; border-radius:10px; transition:all var(--transition-speed); font-weight:500; }
    .sidebar-menu a i { margin-right:12px; font-size:1.2rem; width:24px; text-align:center; }
    .sidebar-menu a:hover, .sidebar-menu a.active { background: rgba(255,255,255,0.1); transform: translateX(5px); box-shadow:0 4px 10px rgba(0,0,0,0.1); }

    .sidebar-divider { height:1px; background: rgba(255,255,255,0.1); margin:1.5rem 1rem; }

    /* === Content === */
    .content {
        margin-left: var(--sidebar-width);
        padding:2rem;
        margin-top: var(--navbar-height);
    }

    .card {
        background: var(--card-bg);
        border-radius:16px;
        padding:2rem;
        box-shadow:0 10px 30px rgba(0,0,0,0.08);
        animation: fadeIn 0.6s ease-out;
    }

    table th { background: var(--primary); color: #fff; }
    .btn-action {
        background: linear-gradient(135deg, var(--primary) 0%, var(--accent) 100%);
        color:white; border:none; border-radius:10px; padding:0.4rem 0.8rem; transition:all var(--transition-speed);
    }
    .btn-action:hover { transform:translateY(-2px); box-shadow:0 6px 15px rgba(26,35,126,0.3); }

    @keyframes fadeIn { from{opacity:0; transform:translateY(20px);} to{opacity:1; transform:translateY(0);} }

    /* Sidebar scrollbar */
    .sidebar::-webkit-scrollbar { width:6px; }
    .sidebar::-webkit-scrollbar-track { background:rgba(255,255,255,0.1); border-radius:10px; }
    .sidebar::-webkit-scrollbar-thumb { background:rgba(255,255,255,0.3); border-radius:10px; }
    .sidebar::-webkit-scrollbar-thumb:hover { background:rgba(255,255,255,0.5); }
</style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-custom fixed-top">
    <div class="container-fluid">
        <a class="navbar-brand" href="index.jsp"> Sanskrita </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="viewOrders.jsp"><i class="fas fa-shopping-cart"></i> Orders</a></li>
                <li class="nav-item"><a class="nav-link" href="viewUsers.jsp"><i class="fas fa-users"></i> Users</a></li>
                <li class="nav-item"><a class="nav-link" href="logout.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<!-- Sidebar -->
<div class="sidebar">
    <div class="sidebar-header">
        <h4>Sanskrita Admin</h4>
        <p>Management portal</p>
    </div>
    <ul class="sidebar-menu">
        <li><a href="addProduct.jsp"><i class="fas fa-plus-circle"></i> Add Product</a></li>
        <li><a href="addCategory.jsp"><i class="fas fa-folder-plus"></i> Add Category</a></li>
        <li><a href="viewProduct.jsp"><i class="fas fa-box-open"></i> View Products</a></li>
        <li><a href="viewOrders.jsp" class="active"><i class="fas fa-shopping-bag"></i> View Orders</a></li>
        <li><a href="viewUsers.jsp"><i class="fas fa-user-friends"></i> View Users</a></li>
        <div class="sidebar-divider"></div>
        <li><a href="logout.jsp"><i class="fas fa-sign-out-alt"></i> Sign Out</a></li>
    </ul>
</div>

<!-- Main Content -->
<div class="content">
    <div class="card">
        <div class="form-header mb-3">
            
            <div>
                <h1 class="form-title">📦 Orders List</h1>
                <p class="form-subtitle">Manage all user orders</p>
            </div>
        </div>

        <%
            OrderDAO dao = new OrderDAO();
            List<Order> orders = dao.getAllOrders();
            request.setAttribute("orders", orders);
        %>

        <c:if test="${empty orders}">
            <div class="alert alert-warning">No orders found.</div>
        </c:if>

        <c:if test="${not empty orders}">
            <div class="table-responsive">
                <table class="table table-bordered align-middle text-center">
                    <thead>
                        <tr>
                            <th>Product Image</th>
                            <th>Product Name</th>
                            <th>User Name</th>
                            <th>Quantity</th>
                            <th>Total Price</th>
                            <th>Order Date</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="o" items="${orders}">
                            <tr>
                                <td>
                                    <c:if test="${not empty o.base64Image}">
                                        <img src="data:image/jpeg;base64,${o.base64Image}" style="width:60px; height:60px; object-fit:cover; border-radius:8px;">
                                    </c:if>
                                </td>
                                <td>${o.productName}</td>
                                <td>${o.userName}</td>
                                <td>${o.quantity}</td>
                                <td>₹${o.totalPrice}</td>
                                <td>${o.orderDate}</td>
                                <td>
                                    <form action="${pageContext.request.contextPath}/DeleteOrderServlet" method="post" style="display:inline;">
                                        <input type="hidden" name="orderId" value="${o.orderId}">
                                        <button type="submit" class="btn-action"><i class="fas fa-trash"></i> Delete</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:if>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Mobile sidebar toggle
    document.addEventListener('DOMContentLoaded', function() {
        const navbarToggler = document.querySelector('.navbar-toggler');
        const sidebar = document.querySelector('.sidebar');
        const sidebarOverlay = document.createElement('div');
        sidebarOverlay.className = 'sidebar-overlay';
        document.body.appendChild(sidebarOverlay);

        navbarToggler.addEventListener('click', function() {
            sidebar.classList.toggle('active');
            sidebarOverlay.classList.toggle('active');
        });
        sidebarOverlay.addEventListener('click', function() {
            sidebar.classList.remove('active');
            sidebarOverlay.classList.remove('active');
        });

        const sidebarLinks = document.querySelectorAll('.sidebar-menu a');
        sidebarLinks.forEach(link => {
            link.addEventListener('click', function() {
                if (window.innerWidth < 992) {
                    sidebar.classList.remove('active');
                    sidebarOverlay.classList.remove('active');
                }
            });
        });
    });
</script>
</body>
</html>
 