<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.code.dao.CartDAO, com.code.database.DBConnect" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Registration - Sanskrita</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">

    <!-- Google Fonts -->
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

        /* Registration Section */
        .register-container {
            display:flex;
            align-items:center;
            justify-content:center;
            min-height:100vh;
            padding-top:90px;
        }

        .register-card {
            display:flex;
            width:1100px;
            background:#fff;
            border-radius:16px;
            overflow:hidden;
            box-shadow:0 8px 20px rgba(0,0,0,0.15);
            min-height:700px;
        }

        .register-image {
            flex:1.4;
            background:url("image/Register1.png") center/cover no-repeat;
        }

        .register-form {
            flex:0.9;
            padding:3rem;
            background:var(--gradient-brown);
            color:var(--cream);
            display:flex;
            flex-direction:column;
            justify-content:center;
        }

        .register-form h2 {
            font-family:'Playfair Display', serif;
            font-weight:700;
            font-size:3rem;
            margin-bottom:10px;
        }

        .register-form p { color:var(--cream); }

        .form-control {
            border-radius:12px;
            border:2px solid #d4af37;
            background:var(--cream);
            color:var(--primary-color);
            margin-bottom:15px;
        }
        .form-floating label {
            color:var(--primary-color);
        }

        .register-btn {
            background:var(--gradient-gold);
            border:none;
            font-weight:600;
            border-radius:30px;
            padding:0.9rem;
            font-size:1.1rem;
            color:var(--primary-color);
            transition:all 0.3s ease;
        }
        .register-btn:hover {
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

        @media(max-width:992px) {
            .register-card { flex-direction:column; }
            .register-image { height:300px; }
        }
    </style>
</head>
<body>
<%
    Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
    int cartCount = 0;
    if(userId != null){
        CartDAO cartDAO = new CartDAO(DBConnect.getConnect());
        cartCount = cartDAO.getCartCount(userId);
    }
%>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg fixed-top">
    <div class="container">
        <a class="navbar-brand d-flex align-items-center" href="index.jsp">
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
                    <li class="nav-item"><a class="nav-link" href="loginPage.jsp">Login</a></li>
                <% } else { %>
                    <li class="nav-item"><a class="nav-link" href="logout.jsp">Logout</a></li>
                <% } %>
            </ul>
        </div>
    </div>
</nav>

<!-- Registration Card -->
<div class="register-container">
    <div class="register-card">
        <!-- Left image -->
        <div class="register-image"></div>

        <!-- Right form -->
        <div class="register-form">
            <div class="form-header mb-3">
                <h2>Create Account</h2>
                <p>Sign up to explore handcrafted student creations</p>
            </div>

            <form action="user" method="post">
                <input type="hidden" name="action" value="register">

                <div class="form-floating">
                    <input type="text" class="form-control" id="username" name="username" placeholder="Username" required>
                    <label for="username"><i class="fas fa-user me-2"></i>Username</label>
                </div>

                <div class="form-floating">
                    <input type="password" class="form-control" id="password" name="password" placeholder="Password" required>
                    <label for="password"><i class="fas fa-lock me-2"></i>Password</label>
                </div>

                <div class="form-floating">
                    <input type="tel" class="form-control" id="phoneNumber" name="phoneNumber" placeholder="Phone Number">
                    <label for="phoneNumber"><i class="fas fa-phone me-2"></i>Phone Number</label>
                </div>

                <div class="form-floating">
                    <input type="email" class="form-control" id="email" name="email" placeholder="Email" required>
                    <label for="email"><i class="fas fa-envelope me-2"></i>Email</label>
                </div>

                <div class="form-floating">
                    <textarea class="form-control" id="fullAddress" name="fullAddress" placeholder="Full Address" style="height:100px"></textarea>
                    <label for="fullAddress"><i class="fas fa-map-marker-alt me-2"></i>Full Address</label>
                </div>

                <button type="submit" class="btn register-btn w-100">
                    <i class="fas fa-user-plus me-2"></i>Create Account
                </button>

                <div class="mt-4">
                    <a href="loginPage.jsp" class="link-btn"><i class="fas fa-sign-in-alt me-1"></i>Already have an account? Login</a>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
