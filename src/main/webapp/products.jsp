 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, java.util.ArrayList" %>
<%@ page import="com.code.dao.ProductDAO, com.code.dao.CategoryDAO, com.code.dao.CartDAO" %>
<%@ page import="com.code.entity.Product, com.code.entity.Category" %>
<%@ page import="com.code.database.DBConnect" %>

<%
    Integer userId = (session != null) ? (Integer) session.getAttribute("userId") : null;
    int cartCount = 0;
    if(userId != null) {
        CartDAO cartDAO = new CartDAO(DBConnect.getConnect());
        cartCount = cartDAO.getCartCount(userId);
    }

    ProductDAO productDAO = new ProductDAO();
    CategoryDAO categoryDAO = new CategoryDAO();
    List<Category> mainCategories = categoryDAO.getAllMainCategoriesWithSub();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Products - Sanskrita</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Playfair+Display:wght@400;500;600;700&display=swap" rel="stylesheet">
    
    <!-- Animate.css -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" rel="stylesheet"/>
    
    <style>
:root { 
    /* Color variables and gradients */
    --primary-blue:#390202; 
    --accent-pink:#f7d36d; 
    --gradient-blue:linear-gradient(135deg, #390202, #5b2813); 
    --gradient-purple:linear-gradient(135deg, #d0a94a, #f7d36d); 
    --sidebar-width:280px; 
    --navbar-height:70px; 
    --transition-speed:0.3s; 
    --gradient-gold:linear-gradient(135deg, #f7d36d, #e6c34d, #fff3b0, #d4af37, #f7d36d); 
}

/* Body and Typography */
body {
    font-family:'Poppins',sans-serif; 
    background:linear-gradient(135deg,#f7e7b2,#fef9e6); 
    min-height:100vh;
    color:#333;
}
h1,h2,h3,h4,h5 {
    font-family:'Playfair Display', serif;
    font-weight:600;
}

/* Navbar Styles */
.navbar {
    background-color:rgba(255,255,255,0.95);
    transition:all 0.3s ease;
    box-shadow:0 2px 10px rgba(0,0,0,0.1);
    padding:1rem 0;
    height:var(--navbar-height);
}
.navbar.scrolled {
    background-color:rgba(255,255,255,0.98);
    padding:0.5rem 0;
    box-shadow:0 5px 20px rgba(0,0,0,0.1);
}
.navbar-brand {
    font-family:'Playfair Display', serif;
    font-weight:700;
    font-size:1.8rem;
    background:#390202;
    -webkit-background-clip:text;
    -webkit-text-fill-color:transparent;
}
.navbar-nav .nav-link {
    color:#333 !important;
    font-weight:500;
    margin:0 0.5rem;
    position:relative;
    display:flex;
    align-items:center;
}
.navbar-nav .nav-link i { margin-right:8px; }

/* Cart Badge */
.cart-count {
    background:var(--accent-pink);
    color:white;
    font-size:0.8rem;
    border-radius:50%;
    padding:2px 6px;
    vertical-align:top;
    margin-left:5px;
}

/* Hero Section */
.products-hero {
    background:linear-gradient(135deg,#f7d36d, #e6c34d, #fff3b0, #d4af37, #f7d36d);
    padding:70px 0 30px; /* top and bottom padding */
    text-align:center;
    margin-top:15px; /* space from navbar */
    margin-bottom:-50px; /* 👈 Reduced gap to 20px between hero and products */
}
.products-hero h1 {
    color:var(--primary-blue);
    font-size:2.5rem;
    margin-bottom:1rem;
}
.products-hero p {
    font-size:1.2rem;
    color:#555;
    max-width:600px;
    margin:0 auto;
}

/* Sidebar Styles */
.sidebar {
    width:var(--sidebar-width);
    background:var(--gradient-blue);
    color:#fff;
    position:fixed;
    top:var(--navbar-height);
    height:calc(100vh - var(--navbar-height));
    padding:1.5rem 1rem;
    border-radius:0 16px 16px 0;
    overflow-y:auto;
    transition:all var(--transition-speed);
    box-shadow:5px 0 15px rgba(0,0,0,0.1);
    z-index:100;
}
.sidebar-header {
    text-align:center;
    margin-bottom:1.5rem;
    padding-bottom:1rem;
    border-bottom:1px solid rgba(255,255,255,0.2);
}
.sidebar-header h4 {
    color:linear-gradient(135deg, #f7d36d, #e6c34d, #fff3b0, #d4af37, #f7d36d); 
    font-weight:700;
    margin-bottom:0.2rem;
    font-family:'Playfair Display', serif;
}
.sidebar-header p {
    font-size:0.85rem;
    color:linear-gradient(135deg, #f7d36d, #e6c34d, #fff3b0, #d4af37, #f7d36d); 
}

/* Category Links */
.category-link {
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:0.7rem 1rem;
    border-radius:8px;
    background:rgba(255,255,255,0.05);
    margin-bottom:0.3rem;
    transition:all var(--transition-speed);
    color:rgba(255,255,255,0.9);
    text-decoration:none;
    border-left:3px solid transparent;
}
.category-link:hover,
.category-link.active {
    background:rgba(255,255,255,0.15);
    color:#fff;
    transform:translateX(5px);
    border-left:3px solid var(--accent-pink);
}

/* Subcategories */
.subcategories {
    max-height:0;
    overflow:hidden;
    transition:max-height var(--transition-speed);
    padding-left:1rem;
}
.subcategories.expanded { max-height:500px; }
.subcategory-link {
    display:block;
    padding:0.6rem 1rem;
    color:rgba(255,255,255,0.7);
    font-size:0.9rem;
    border-radius:6px;
    margin:0.2rem 0;
    text-decoration:none;
    transition:all var(--transition-speed);
    border-left:2px solid transparent;
}
.subcategory-link:hover,
.subcategory-link.active {
    background:rgba(255,255,255,0.1);
    color:#fff;
    border-left:2px solid #fef9e6;
}

/* Toggle icon */
.toggle-icon { transition:transform var(--transition-speed); }
.toggle-icon.rotated { transform:rotate(180deg); }

/* Main Content */
.content {
    margin-left:var(--sidebar-width);
    padding:2rem;
    margin-top:var(--navbar-height);
    min-height:calc(100vh - var(--navbar-height));
}

/* Product Grid */
.products-grid {
    display:grid;
    grid-template-columns:repeat(auto-fill,minmax(280px,1fr));
    gap:1.5rem;
}
.product-card {
    background:white;
    border-radius:16px;
    overflow:hidden;
    box-shadow:0 10px 30px rgba(0,0,0,0.1);
    transition:all 0.4s ease;
    border:none;
    animation:fadeInUp 0.6s ease-out;
}
.product-card:hover {
    transform:translateY(-10px);
    box-shadow:0 15px 35px rgba(0,0,0,0.2);
}
.product-image {
    width:100%;
    height:220px;
    object-fit:cover;
    transition:transform 0.5s ease;
}
.product-card:hover .product-image { transform:scale(1.05); }
.product-info { padding:1.5rem; text-align:center; }
.product-name {
    font-weight:600;
    font-size:1.2rem;
    margin-bottom:0.5rem;
    color:var(--primary-blue);
    font-family:'Playfair Display', serif;
}
.product-price {
    font-weight:700;
    font-size:1.4rem;
    color:var(--gradient-gold);
    margin-bottom:1.2rem;
}

/* Buttons */
.btn-cart {
    background:var(--gradient-blue);
    color:#fff;
    width:100%;
    border-radius:25px;
    border:none;
    padding:10px 15px;
    transition:all 0.3s ease;
    font-weight:600;
    box-shadow:0 5px 15px rgba(57,2,2,0.4);
}
.btn-cart:hover {
    background:var(--gradient-purple);
    transform:translateY(-3px);
    box-shadow:0 8px 20px rgba(57,2,2,0.6);
}
.no-products {
    grid-column:1/-1;
    text-align:center;
    padding:3rem;
    background:white;
    border-radius:16px;
    box-shadow:0 10px 30px rgba(0,0,0,0.1);
    animation:fadeIn 0.6s ease-out;
}
.no-products i { color:var(--primary-blue); margin-bottom:1rem; font-size:4rem; }
.no-products h3 { color:var(--primary-blue); margin-bottom:1rem; font-family:'Playfair Display', serif; }
.no-products p { color:#666; margin-bottom:1.5rem; }

/* Primary Buttons */
.btn-primary {
    background:var(--gradient-blue);
    border:none;
    border-radius:25px;
    padding:10px 25px;
    font-weight:600;
    transition:all 0.3s ease;
    color:white;
    text-decoration:none;
    display:inline-block;
}
.btn-primary:hover {
    background:var(--gradient-purple);
    transform:translateY(-3px);
    box-shadow:0 8px 20px rgba(57,2,2,0.6);
    color:white;
}

/* Overlay & Image effects */
.sidebar-overlay {
    display:none;
    position:fixed;
    top:0;
    left:0;
    width:100%;
    height:100%;
    background:rgba(0,0,0,0.5);
    z-index:99;
}
.product-image-wrapper { position: relative; overflow: hidden; }
.image-description-overlay {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(57, 2, 2, 0.85);
    color: #fff;
    display: flex;
    align-items: center;
    justify-content: center;
    text-align: center;
    padding: 1rem;
    font-size: 0.95rem;
    opacity: 0;
    transition: opacity 0.3s ease, backdrop-filter 0.3s ease;
    backdrop-filter: blur(4px);
}
.navbar-logo { height: 50px; width: auto; object-fit: contain; }
.product-image-wrapper:hover .image-description-overlay { opacity: 1; }

/* Animations */
@keyframes fadeInUp { from{opacity:0;transform:translateY(30px);} to{opacity:1;transform:translateY(0);} }
@keyframes fadeIn { from{opacity:0;} to{opacity:1;} }

/* Responsive Styles */
@media(max-width:992px){
    .content{margin-left:0;padding:1.5rem;}
    .sidebar{transform:translateX(-100%);z-index:101;}
    .sidebar.active{transform:translateX(0);}
    .sidebar-overlay.active{display:block;}
    .products-grid{grid-template-columns:repeat(auto-fill,minmax(250px,1fr));}
    .products-hero{padding:80px 0 30px;}
    .products-hero h1{font-size:2rem;}
}
@media(max-width:768px){
    .products-hero{padding:70px 0 20px;} /* Adjusted padding for smaller screens */
    .products-hero h1{font-size:1.8rem;}
    .products-hero p{font-size:1rem;}
}
@media(max-width:576px){
    .products-grid{grid-template-columns:1fr;}
    .navbar-brand{font-size:1.5rem;}
    .content{padding:1rem;}
}
</style>
    
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-light fixed-top">
    <div class="container">
    	<a class="navbar-brand d-flex align-items-center" href="#">
        		<img src="image/Sanskrita%20logo%20black.png" alt="Logo" class="navbar-logo me-2" style="margin-left: -60px; ">
     		 </a>
        <a class="navbar-brand" href="index.jsp">Sanskrita</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
                <li class="nav-item"><a class="nav-link active" href="products.jsp">Products</a></li>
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

<div class="sidebar-overlay"></div>

<!-- Hero -->
<section class="products-hero">
    <div class="container">
        <h1 class="animate__animated animate__fadeInUp">Discover Our Products</h1>
        <p class="animate__animated animate__fadeInUp animate__delay-1s">Explore the innovative creations from our talented students across various departments.</p>
    </div>
</section>

<!-- Sidebar -->
<div class="sidebar">
    <!-- Sidebar Header -->
    <div class="sidebar-header">
        <h4>Sanskrita</h4>
        <p>Browse Categories</p>
    </div>

    <!-- View All Products -->
    <a href="#" class="category-link" onclick="loadProducts(null, null); return false;">
        <i class="fas fa-th-large me-2"></i> View All Products
    </a>
 
    <div class="category-section">
        <div class="category-title">
            <i class="fas fa-tags"></i> Categories
        </div>

        <% for(Category cat : mainCategories){ 
            boolean hasSub = (cat.getSubcategories()!=null && !cat.getSubcategories().isEmpty());
        %>
        <div class="category-item">
 
            <a href="#" 
               class="category-link" 
               data-category-id="<%=cat.getCategoryId()%>" 
               onclick="loadProductsByCategory(event,<%=cat.getCategoryId()%>); <% if(hasSub){ %> toggleSub(event,<%=cat.getCategoryId()%>); <% } %> return false;">
               
                <i class="fas fa-folder me-2"></i> <%=cat.getCategoryName()%>
                
                <% if(hasSub){ %>
                    <i class="fas fa-chevron-down ms-auto toggle-icon"></i>
                <% } %>
            </a>
 
            <% if(hasSub){ %>
                <div class="subcategories" id="sub-<%=cat.getCategoryId()%>">
                    <% for(Category sub: cat.getSubcategories()){ %>
                        <a href="#" 
                           class="subcategory-link" 
                           data-subcategory-id="<%=sub.getCategoryId()%>" 
                           onclick="loadProductsBySubcategory(event,<%=sub.getCategoryId()%>); return false;">
                            <i class="fas fa-angle-right me-2"></i> <%=sub.getCategoryName()%>
                        </a>
                    <% } %>
                </div>
            <% } %>
        </div>
        <% } %>
    </div>
</div>


<!-- Content -->
<div class="content">
    <div class="products-grid" id="productsGrid">
        <!-- Products will load here via AJAX -->
        <div class="no-products">
            <i class="fas fa-box-open"></i>
            <h3>Loading Products...</h3>
        </div>
    </div>
</div>

<!-- Footer -->
<footer class="footer">
    <div class="container">
        <div class="footer-bottom">
            <p>&copy; 2025 Sanskrita. All rights reserved.</p>
        </div>
    </div>
</footer>

<!-- JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
document.addEventListener('DOMContentLoaded', function(){
    loadProducts(null, null); // Load ALL products by default on page load
});

function toggleSub(event, categoryId){
    if(!categoryId) return;
    let sub = document.getElementById('sub-' + categoryId);
    if(sub){
        sub.classList.toggle('expanded');
        let icon = event.currentTarget.querySelector('.toggle-icon');
        if(icon) icon.classList.toggle('rotated');
    }
}

// Load products by category
function loadProductsByCategory(event, categoryId){
    if(event) event.preventDefault();
    fetch('ProductsServlet?categoryId=' + categoryId)
        .then(res => res.text())
        .then(html => {
            document.getElementById('productsGrid').innerHTML = html;
        });
}

// Load products by subcategory
function loadProductsBySubcategory(event, subcategoryId){
    if(event) event.preventDefault();
    fetch('ProductsServlet?subcategoryId=' + subcategoryId)
        .then(res => res.text())
        .then(html => {
            document.getElementById('productsGrid').innerHTML = html;
        });
}

// Add to cart
function addToCart(productId){
    fetch('CartServlet?action=add&productId=' + productId)
    .then(res => res.json())
    .then(data => {
        if(data.success){
            // Update cart count silently
            let countEl = document.getElementById('cartCount');
            countEl.textContent = data.cartCount;
        } else {
            console.error('Error adding product to cart!');
        }
    })
    .catch(err => console.error('Cart error:', err));
}


function loadProducts(categoryId, subcategoryId) {
    let url = "ProductsServlet";
    if(categoryId) url += "?categoryId=" + categoryId;
    else if(subcategoryId) url += "?subcategoryId=" + subcategoryId;

    fetch(url)
        .then(res => res.text())
        .then(data => {
            document.querySelector(".products-grid").innerHTML = data;
        })
        .catch(err => console.error("Error loading products:", err));
}
</script>


</body>
</html>
 