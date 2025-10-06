<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.code.dao.CartDAO, com.code.database.DBConnect" %>
<%
    Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
    int cartCount = 0;
    if(userId != null){
        CartDAO cartDAO = new CartDAO(DBConnect.getConnect());
        cartCount = cartDAO.getCartCount(userId);
    }

    String successMessage = (String) request.getAttribute("successMessage");
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Login - Sanskrita</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Playfair+Display:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary-color:#390202;
            --cream:#f7efd0;
            --gradient-gold:linear-gradient(135deg,#f7d36d,#e6c34d,#fff3b0,#d4af37,#f7d36d);
            --gradient-brown:linear-gradient(135deg, #390202, #5b2813);
        }

        body {
            font-family:'Poppins',sans-serif;
            background:var(--cream);
            min-height:100vh;
        }

        /* Navbar */
        .navbar {
            background:#fff;
            padding:0.5rem 0;
            box-shadow:0 3px 10px rgba(0,0,0,0.08);
        }
        .navbar-brand {
            font-family:'Playfair Display', serif;
            font-weight:700;
            font-size:2rem;
            color:var(--primary-color) !important;
        }
        .navbar-logo { height:55px; width:auto; object-fit:contain; }
        .nav-link {
            color:#333 !important;
            font-weight:500;
            margin:0 0.5rem;
        }
        .cart-count {
            background:var(--primary-color);
            color:white;
            font-size:0.8rem;
            border-radius:50%;
            padding:2px 6px;
            margin-left:5px;
        }

        /* Login Section */
        .login-container {
            display:flex;
            align-items:center;
            justify-content:center;
            min-height:100vh;
            padding-top:90px;
        }
        .login-card {
            display:flex;
            width:1100px;
            background:#fff;
            border-radius:16px;
            overflow:hidden;
            box-shadow:0 8px 20px rgba(0,0,0,0.15);
            min-height:700px;
        }
        .login-image {
            flex:1.4; /* more space */
            background:url("image/Login1.png") center/cover no-repeat;
        }
        .login-form {
            flex:0.9; /* smaller space */
            padding:3rem;
            background:var(--gradient-brown);
            color:var(--cream);
            display:flex;
            flex-direction:column;
            justify-content:center;
        }
        .login-form h2 {
            font-family:'Playfair Display', serif;
            font-weight:700;
            font-size:3.5rem;
            color:var(--cream);
        }
        .login-form p { color:var(--cream); }

        /* Form Controls */
        .form-control {
            border-radius:12px;
            border:2px solid #d4af37;
            background:var(--cream);
            color:var(--primary-color);
        }
        .form-floating label {
            color:var(--primary-color);
        }

        /* Buttons */
        .login-btn {
            background:var(--gradient-gold);
            border:none;
            font-weight:600;
            border-radius:30px;
            padding:0.9rem;
            font-size:1.1rem;
            color:var(--primary-color);
            transition:all 0.3s ease;
        }
        .login-btn:hover {
            transform:translateY(-2px);
            box-shadow:0 5px 15px rgba(0,0,0,0.2);
        }

        .link-btn {
            background:var(--cream);
            color:var(--primary-color);
            border-radius:25px;
            padding:0.6rem 1.2rem;
            font-weight:600;
            border:none;
            margin-right:10px;
            text-decoration:none;
            display:inline-block;
            transition:0.3s ease;
        }
        .link-btn:hover {
            background:#fff3b0;
            color:var(--primary-color);
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg fixed-top">
    <div class="container">
        <a class="navbar-brand d-flex align-items-center" href="#">
            <img src="image/Sanskrita%20logo%20black.png" alt="Logo" class="navbar-logo me-2">
        </a>
        <a class="navbar-brand" href="index.jsp">Sanskrita</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="products.jsp">Products</a></li>
                <li class="nav-item">
                    <a class="nav-link" href="cart.jsp"><i class="fas fa-shopping-cart"></i> Cart (<span id="cartCount"><%=cartCount%></span>)</a>
                </li>
                <% if(userId==null){ %>
                    <li class="nav-item"><a class="nav-link active" href="loginPage.jsp">Login</a></li>
                <% } else { %>
                    <li class="nav-item"><a class="nav-link" href="logout.jsp">Logout</a></li>
                <% } %>
            </ul>
        </div>
    </div>
</nav>

<!-- Login Card -->
<div class="login-container">
    <div class="login-card">
        <!-- Left image -->
        <div class="login-image"></div>

        <!-- Right form -->
        <div class="login-form">
            <div class="form-header mb-3">
                <h2>User Login</h2>
                <p>Sign in to your Sanskrita account</p>
            </div>

            <% if(successMessage != null) { %>
            <div class="alert alert-success">
                <i class="fas fa-check-circle me-2"></i><%= successMessage %>
            </div>
            <% } %>

            <% if(errorMessage != null) { %>
            <div class="alert alert-danger">
                <i class="fas fa-exclamation-circle me-2"></i><%= errorMessage %>
            </div>
            <% } %>

            <form action="user" method="post">
                <input type="hidden" name="action" value="login">
                <div class="form-floating mb-3">
                    <input type="text" class="form-control" id="username" name="username" placeholder="Username" required>
                    <label for="username"><i class="fas fa-user me-2"></i>Username</label>
                </div>
                <div class="form-floating mb-3">
                    <input type="password" class="form-control" id="password" name="password" placeholder="Password" required>
                    <label for="password"><i class="fas fa-lock me-2"></i>Password</label>
                </div>
                <button type="submit" class="btn login-btn w-100">
                    <i class="fas fa-sign-in-alt me-2"></i>Sign In
                </button>
            </form>

            <!-- Buttons -->
            <div class="mt-4">
                <a href="register.jsp" class="link-btn"><i class="fas fa-user-plus me-1"></i>Create Account</a>
                <a href="adminLogin.jsp" class="link-btn"><i class="fas fa-cog me-2"></i>Admin Login</a>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
