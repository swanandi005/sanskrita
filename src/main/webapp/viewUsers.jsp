 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="com.code.dao.UserDAO, com.code.entity.User, java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>View Users - Sanskrita Admin</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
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

body {
    font-family:'Segoe UI', sans-serif;
    background: linear-gradient(135deg,#f5f7fa 0%,#e4e8f0 100%);
    min-height:100vh;
}

.navbar-custom {
    background: linear-gradient(135deg,var(--primary-dark) 0%,var(--primary) 100%);
    height: var(--navbar-height);
    padding:0 1.5rem;
    color:#fff;
    z-index:1030;
}

.navbar-custom .navbar-brand {
    color:#fff;
    font-weight:700;
    font-size:1.5rem;
    display:flex;
    align-items:center;
}

.navbar-custom .navbar-brand i { margin-right: 10px; }

.navbar-custom .nav-link {
    color: var(--text-light);
    font-weight:500;
    padding:0.5rem 1rem;
    border-radius:8px;
    transition: all var(--transition-speed);
    display:flex;
    align-items:center;
}

.navbar-custom .nav-link i { margin-right:8px; }
.navbar-custom .nav-link:hover, .navbar-custom .nav-link.active { background: rgba(255,255,255,0.1); color:#fff; transform: translateY(-2px); }

.sidebar {
    width: var(--sidebar-width);
    height: calc(100vh - var(--navbar-height));
    background: linear-gradient(180deg,var(--primary-dark) 0%,var(--primary) 100%);
    color:#fff;
    position:fixed;
    top:var(--navbar-height);
    left:0;
    padding:2rem 0;
    overflow-y:auto;
    box-shadow:5px 0 15px rgba(0,0,0,0.05);
    transition: all var(--transition-speed);
    z-index:1020;
}

.sidebar-menu { list-style:none; padding:0; }
.sidebar-menu li { margin-bottom:0.5rem; padding:0 1rem; }
.sidebar-menu a {
    display:flex; align-items:center; padding:0.85rem 1.2rem; color:var(--text-light); text-decoration:none;
    border-radius:10px; transition:all var(--transition-speed); font-weight:500;
}
.sidebar-menu a i { margin-right:12px; font-size:1.2rem; width:24px; text-align:center; }
.sidebar-menu a:hover, .sidebar-menu a.active { background: rgba(255,255,255,0.1); transform: translateX(5px); box-shadow:0 4px 10px rgba(0,0,0,0.1); }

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

.card h3 { color: var(--primary); font-weight:bold; margin-bottom:20px; }

table th { background: var(--primary); color: #fff; }

@keyframes fadeIn { from{opacity:0; transform:translateY(20px);} to{opacity:1; transform:translateY(0);} }
</style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-custom fixed-top">
    <div class="container-fluid">
        <a class="navbar-brand" href="index.jsp">Sanskrita</a>
        <ul class="navbar-nav ms-auto">
            <li class="nav-item"><a class="nav-link" href="viewOrders.jsp"><i class="fas fa-shopping-cart"></i> Orders</a></li>
            <li class="nav-item"><a class="nav-link active" href="viewUsers.jsp"><i class="fas fa-users"></i> Users</a></li>
            <li class="nav-item"><a class="nav-link" href="index.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
        </ul>
    </div>
</nav>

<!-- Sidebar -->
<div class="sidebar">
    <ul class="sidebar-menu">
        <li><a href="addProduct.jsp"><i class="fas fa-plus-circle"></i> Add Product</a></li>
        <li><a href="addCategory.jsp"><i class="fas fa-folder-plus"></i> Add Category</a></li>
        <li><a href="viewProduct.jsp"><i class="fas fa-box-open"></i> View Products</a></li>
        <li><a href="viewOrders.jsp"><i class="fas fa-shopping-bag"></i> View Orders</a></li>
        <li><a href="viewUsers.jsp" class="active"><i class="fas fa-user-friends"></i> View Users</a></li>
        <li><a href="index.jsp"><i class="fas fa-sign-out-alt"></i> Sign Out</a></li>
    </ul>
</div>

<!-- Main Content -->
<div class="content">
    <div class="card">
        <h3 class="mb-4"><i class="fas fa-user-friends"></i> Users List</h3>

        <%
            UserDAO userDAO = new UserDAO();
            List<User> users = userDAO.getAllUsers();
            request.setAttribute("users", users);
        %>

        <c:if test="${empty users}">
            <div class="alert alert-warning">No users found.</div>
        </c:if>

        <c:if test="${not empty users}">
            <div class="table-responsive">
                <table class="table table-bordered align-middle text-center">
                    <thead>
                        <tr>
                            <th>User ID</th>
                            <th>Username</th>
                            <th>Phone Number</th>
                            <th>Email</th>
                            <th>Full Address</th>
                            <th>Created At</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="u" items="${users}">
                            <tr>
                                <td>${u.userId}</td>
                                <td>${u.username}</td>
                                <td>${u.phoneNumber}</td>
                                <td>${u.email}</td>
                                <td>${u.fullAddress}</td>
                                <td>${u.createdAt}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:if>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
 