<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.code.dao.ProductDAO, com.code.dao.CategoryDAO, com.code.entity.Product, com.code.entity.Category, java.util.List" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%
    // Fetch main categories and subcategories
    CategoryDAO categoryDAO = new CategoryDAO();
    List<Category> mainCategories = categoryDAO.getAllMainCategoriesWithSub();

    // Get selected category or subcategory from request
    String categoryIdParam = request.getParameter("categoryId");
    String subcategoryIdParam = request.getParameter("subcategoryId");

    ProductDAO productDAO = new ProductDAO();
    List<Product> products;

    if(subcategoryIdParam != null && !subcategoryIdParam.isEmpty()){
        int subId = Integer.parseInt(subcategoryIdParam);
        products = productDAO.getProductsBySubcategory(subId);
    } else if(categoryIdParam != null && !categoryIdParam.isEmpty()){
        int catId = Integer.parseInt(categoryIdParam);
        products = productDAO.getProductsByCategory(catId);
    } else {
        products = productDAO.getAllProducts();
    }

    request.setAttribute("products", products);
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>View Products - Sanskrita Admin</title>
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
        --sidebar-width: 280px;
        --navbar-height: 70px;
        --transition-speed: 0.3s;
    }

    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
        background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%);
        min-height: 100vh;
        color: #333;
        line-height: 1.6;
    }

    /* Navbar */
    .navbar-custom {
        background: linear-gradient(135deg, var(--primary-dark) 0%, var(--primary) 100%);
        height: var(--navbar-height);
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
        backdrop-filter: blur(10px);
        border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        padding: 0 1.5rem;
        z-index: 1030;
    }

    .navbar-custom .navbar-brand {
        color: #fff;
        font-weight: 700;
        font-size: 1.5rem;
        letter-spacing: 0.5px;
        display: flex;
        align-items: center;
    }

    .navbar-custom .navbar-brand i {
        margin-right: 10px;
        font-size: 1.8rem;
    }

    .navbar-custom .nav-link {
        color: var(--text-light);
        font-weight: 500;
        padding: 0.5rem 1rem;
        border-radius: 8px;
        transition: all var(--transition-speed);
        display: flex;
        align-items: center;
    }

    .navbar-custom .nav-link i {
        margin-right: 8px;
        font-size: 1.1rem;
    }

    .navbar-custom .nav-link:hover {
        background: rgba(255, 255, 255, 0.1);
        color: #fff;
        transform: translateY(-2px);
    }

    .navbar-toggler {
        border: none;
        padding: 0.25rem 0.5rem;
    }

    .navbar-toggler:focus {
        box-shadow: none;
    }

    .navbar-toggler-icon {
        background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 30 30'%3e%3cpath stroke='rgba%28255, 255, 255, 1%29' stroke-linecap='round' stroke-miterlimit='10' stroke-width='2' d='M4 7h22M4 15h22M4 23h22'/%3e%3c/svg%3e");
    }

    /* Sidebar */
    .sidebar {
        width: var(--sidebar-width);
        height: calc(100vh - var(--navbar-height));
        background: linear-gradient(180deg, var(--primary-dark) 0%, var(--primary) 100%);
        color: #fff;
        position: fixed;
        left: 0;
        top: var(--navbar-height);
        padding: 1.5rem 0;
        box-shadow: 5px 0 15px rgba(0, 0, 0, 0.05);
        z-index: 1020;
        transition: all var(--transition-speed);
        overflow-y: auto;
    }

    .sidebar-header {
        text-align: center;
        margin-bottom: 1.5rem;
        padding: 0 1.5rem;
    }

    .sidebar-header h4 {
        font-weight: 600;
        font-size: 1.3rem;
        margin-bottom: 0.5rem;
        color: #fff;
    }

    .sidebar-header p {
        font-size: 0.85rem;
        color: var(--text-muted);
    }

    .sidebar-menu {
        list-style: none;
        padding: 0;
        margin-top: 1.5rem;
    }

    .sidebar-menu li {
        margin-bottom: 0.3rem;
        padding: 0 1rem;
    }

    .sidebar-menu a {
        display: flex;
        align-items: center;
        padding: 0.85rem 1.2rem;
        color: var(--text-light);
        text-decoration: none;
        border-radius: 10px;
        transition: all var(--transition-speed);
        font-weight: 500;
    }

    .sidebar-menu a i {
        margin-right: 12px;
        font-size: 1.2rem;
        width: 24px;
        text-align: center;
    }

    .sidebar-menu a:hover, .sidebar-menu a.active {
        background: rgba(255, 255, 255, 0.1);
        color: #fff;
        transform: translateX(5px);
        box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
    }

    /* Category Section */
    .category-section {
        margin-bottom: 1.5rem;
    }

    .category-title {
        font-weight: 600;
        font-size: 1rem;
        margin-bottom: 0.5rem;
        padding: 0 1.5rem;
        color: var(--text-light);
        display: flex;
        align-items: center;
    }

    .category-title i {
        margin-right: 8px;
    }

    .category-item {
        background: rgba(255, 255, 255, 0.05);
        border-radius: 8px;
        margin: 0.3rem 1rem;
        transition: all var(--transition-speed);
    }

    .category-item:hover {
        background: rgba(255, 255, 255, 0.1);
        transform: translateX(3px);
    }

    .category-link {
        display: flex;
        align-items: center;
        padding: 0.7rem 1rem;
        color: var(--text-light);
        text-decoration: none;
        border-radius: 8px;
        font-weight: 500;
        transition: all var(--transition-speed);
        cursor: pointer;
    }

    .category-link i {
        margin-right: 10px;
        font-size: 1rem;
        transition: transform var(--transition-speed);
    }

    .category-link.active {
        background: rgba(255, 255, 255, 0.15);
        color: #fff;
    }

    .subcategories {
        max-height: 0;
        overflow: hidden;
        transition: max-height var(--transition-speed);
        padding-left: 1.5rem;
    }

    .subcategories.expanded {
        max-height: 500px;
    }

    .subcategory-link {
        display: block;
        padding: 0.6rem 1rem;
        color: var(--text-muted);
        text-decoration: none;
        border-radius: 6px;
        margin: 0.2rem 0;
        transition: all var(--transition-speed);
        font-size: 0.9rem;
    }

    .subcategory-link:hover, .subcategory-link.active {
        background: rgba(255, 255, 255, 0.1);
        color: #fff;
    }

    .sidebar-divider {
        height: 1px;
        background: rgba(255, 255, 255, 0.1);
        margin: 1.5rem 1rem;
    }

    /* Main Content */
    .content {
        margin-left: var(--sidebar-width);
        padding: 2rem;
        margin-top: var(--navbar-height);
        transition: all var(--transition-speed);
    }

    .page-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 2rem;
        animation: fadeIn 0.6s ease-out;
    }

    .page-title {
        color: var(--primary);
        font-weight: 700;
        font-size: 2rem;
        margin-bottom: 0.5rem;
    }

    .page-subtitle {
        color: #666;
        font-size: 1.1rem;
    }

    .products-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
        gap: 1.5rem;
        animation: fadeIn 0.8s ease-out;
    }

    .product-card {
        background: var(--card-bg);
        border-radius: 16px;
        overflow: hidden;
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        transition: all var(--transition-speed);
        border: 1px solid rgba(255, 255, 255, 0.8);
        backdrop-filter: blur(10px);
    }

    .product-card:hover {
        transform: translateY(-8px);
        box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
    }

    .product-image {
        width: 100%;
        height: 200px;
        object-fit: cover;
        border-bottom: 1px solid rgba(0, 0, 0, 0.05);
    }

    .product-info {
        padding: 1.5rem;
    }

    .product-name {
        font-weight: 600;
        font-size: 1.2rem;
        margin-bottom: 0.5rem;
        color: var(--primary);
    }

    .product-description {
        color: #666;
        font-size: 0.9rem;
        margin-bottom: 1rem;
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }

    .product-price {
        font-weight: 700;
        font-size: 1.3rem;
        color: var(--primary);
        margin-bottom: 1rem;
    }

    .product-meta {
        display: flex;
        justify-content: space-between;
        font-size: 0.85rem;
        color: #888;
    }

    .no-products {
        text-align: center;
        padding: 3rem;
        background: var(--card-bg);
        border-radius: 16px;
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        animation: fadeIn 0.8s ease-out;
    }

    .no-products i {
        font-size: 4rem;
        color: #ccc;
        margin-bottom: 1rem;
    }

    .no-products h3 {
        color: var(--primary);
        margin-bottom: 1rem;
    }

    .no-products p {
        color: #666;
        font-size: 1.1rem;
    }

    /* Responsive */
    @media (max-width: 1200px) {
        .products-grid {
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
        }
    }

    @media (max-width: 992px) {
        .sidebar {
            transform: translateX(-100%);
        }
        
        .sidebar.active {
            transform: translateX(0);
        }
        
        .content {
            margin-left: 0;
            padding: 1.5rem;
        }
        
        .sidebar-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            z-index: 1019;
            display: none;
        }
        
        .sidebar-overlay.active {
            display: block;
        }
        
        .products-grid {
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
        }
    }

    @media (max-width: 768px) {
        .products-grid {
            grid-template-columns: 1fr;
        }
        
        .page-header {
            flex-direction: column;
            align-items: flex-start;
        }
        
        .page-title {
            font-size: 1.8rem;
        }
    }

    /* Animation for page load */
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .content > * {
        animation: fadeIn 0.5s ease-out;
    }

    /* Custom scrollbar for sidebar */
    .sidebar::-webkit-scrollbar {
        width: 6px;
    }

    .sidebar::-webkit-scrollbar-track {
        background: rgba(255, 255, 255, 0.1);
        border-radius: 10px;
    }

    .sidebar::-webkit-scrollbar-thumb {
        background: rgba(255, 255, 255, 0.3);
        border-radius: 10px;
    }

    .sidebar::-webkit-scrollbar-thumb:hover {
        background: rgba(255, 255, 255, 0.5);
    }
    
    
    .btn-all-products { background-color: #1a237e; color: #fff; width: 100%; margin-bottom: 15px; border-radius: 5px; }
    .btn-all-products:hover { background-color: #303f9f; }
    
</style>
</head>
<body class="bg-light">

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-custom fixed-top">
        <div class="container-fluid">
            <a class="navbar-brand" href="index.jsp">
                Sanskrita
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="viewOrders.jsp">
                            <i class="fas fa-shopping-cart"></i>Orders
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="viewUsers.jsp">
                            <i class="fas fa-users"></i>Users
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="index.jsp">
                            <i class="fas fa-sign-out-alt"></i>Logout
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Sidebar Overlay for Mobile -->
    <div class="sidebar-overlay"></div>

    <!-- Sidebar -->
    <div class="sidebar">
        <div class="sidebar-header">
            <h4>Sanskrita Admin</h4>
            <p>Management portal</p>
        </div>
        
        <ul class="sidebar-menu">
        	<a href="viewOrders.jsp"><i class="fas fa-shopping-bag"></i>View All Products</a>
       </ul>
        
        <!-- Categories Section -->
        <div class="category-section">
            <div class="category-title">
                <i class="fas fa-tags"></i>Categories
            </div>
            
            <% for(Category cat : mainCategories) { 
                boolean isActiveCategory = (categoryIdParam != null && categoryIdParam.equals(""+cat.getCategoryId()));
                boolean hasSubcategories = (cat.getSubcategories() != null && !cat.getSubcategories().isEmpty());
            %>
                <div class="category-item">
                    <a href="viewProduct.jsp?categoryId=<%=cat.getCategoryId()%>" 
                       class="category-link <%= isActiveCategory ? "active" : "" %>" 
                       onclick="toggleSub(event, <%=cat.getCategoryId()%>);">
                        <i class="fas fa-folder"></i><%= cat.getCategoryName() %>
                        <% if(hasSubcategories) { %>
                            <i class="fas fa-chevron-down ms-auto toggle-icon <%= isActiveCategory ? "rotated" : "" %>"></i>
                        <% } %>
                    </a>
                    <% if(hasSubcategories) { %>
                        <div class="subcategories <%= isActiveCategory ? "expanded" : "" %>" id="sub-<%=cat.getCategoryId()%>">
                            <% for(Category sub : cat.getSubcategories()) { 
                                boolean isActiveSubcategory = (subcategoryIdParam != null && subcategoryIdParam.equals(""+sub.getCategoryId()));
                            %>
                                <a href="viewProduct.jsp?subcategoryId=<%=sub.getCategoryId()%>" 
                                   class="subcategory-link <%= isActiveSubcategory ? "active" : "" %>">
                                    <%= sub.getCategoryName() %>
                                </a>
                            <% } %>
                        </div>
                    <% } %>
                </div>
            <% } %>
        </div>
        
        <div class="sidebar-divider"></div>
        
        <!-- Admin Menu -->
        <ul class="sidebar-menu">
            <li><a href="addProduct.jsp"><i class="fas fa-plus-circle"></i>Add Product</a></li>
            <li><a href="addCategory.jsp"><i class="fas fa-folder-plus"></i>Add Category</a></li>
            <li><a href="viewProduct.jsp" class="active"><i class="fas fa-box-open"></i>View Products</a></li>
            <li><a href="viewOrders.jsp"><i class="fas fa-shopping-bag"></i>View Orders</a></li>
            <li><a href="viewUsers.jsp"><i class="fas fa-user-friends"></i>View Users</a></li>
            <div class="sidebar-divider"></div>
            <li><a href="logout.jsp"><i class="fas fa-sign-out-alt"></i>Sign Out</a></li>
        </ul>
    </div>

    <!-- Main Content -->
    <div class="content">
        <div class="page-header">
            <div>
                <h1 class="page-title">View Products</h1>
                <p class="page-subtitle">Manage and browse your product inventory</p>
            </div>
        </div>
        
        <% if(products.isEmpty()){ %>
            <div class="no-products">
                <i class="fas fa-box-open"></i>
                <h3>No Products Found</h3>
                <p>There are no products available for the selected category.</p>
                <a href="viewProduct.jsp" class="btn btn-primary mt-3">View All Products</a>
            </div>
        <% } else { %>
            <div class="products-grid">
                <% for(Product p : products){ %>
                    <div class="product-card">
                        <img src="ImageServlet?id=<%=p.getProductId()%>" 
                             alt="<%=p.getProductName()%>" 
                             class="product-image"
                             onerror="this.src='https://via.placeholder.com/300x200/1a237e/ffffff?text=No+Image'">
                        <div class="product-info">
                            <h3 class="product-name"><%=p.getProductName()%></h3>
                            
                            <div class="product-price">₹<%=p.getPrice()%></div>
                            
                        </div>
                    </div>
                <% } %>
            </div>
        <% } %>
    </div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Mobile sidebar toggle
    document.addEventListener('DOMContentLoaded', function() {
        const navbarToggler = document.querySelector('.navbar-toggler');
        const sidebar = document.querySelector('.sidebar');
        const sidebarOverlay = document.querySelector('.sidebar-overlay');
        
        navbarToggler.addEventListener('click', function() {
            sidebar.classList.toggle('active');
            sidebarOverlay.classList.toggle('active');
        });
        
        sidebarOverlay.addEventListener('click', function() {
            sidebar.classList.remove('active');
            sidebarOverlay.classList.remove('active');
        });
        
        // Close sidebar when clicking on a link (mobile)
        const sidebarLinks = document.querySelectorAll('.sidebar-menu a, .subcategory-link');
        sidebarLinks.forEach(link => {
            link.addEventListener('click', function() {
                if (window.innerWidth < 992) {
                    sidebar.classList.remove('active');
                    sidebarOverlay.classList.remove('active');
                }
            });
        });
        
        // Add fade-in animation to product cards
        const productCards = document.querySelectorAll('.product-card');
        productCards.forEach((card, index) => {
            card.style.animationDelay = `${index * 0.1}s`;
        });
    });

    function toggleSub(event, catId) {
        event.preventDefault();
        const sub = document.getElementById("sub-" + catId);
        const icon = event.currentTarget.querySelector('.toggle-icon');
        
        if (sub) {
            // Toggle expanded class
            sub.classList.toggle('expanded');
            
            // Rotate icon
            if (sub.classList.contains('expanded')) {
                icon.classList.add('rotated');
                icon.style.transform = 'rotate(180deg)';
            } else {
                icon.classList.remove('rotated');
                icon.style.transform = 'rotate(0deg)';
            }
            
            // Close other expanded categories
            document.querySelectorAll('.subcategories').forEach(otherSub => {
                if (otherSub !== sub && otherSub.classList.contains('expanded')) {
                    otherSub.classList.remove('expanded');
                    const otherIcon = otherSub.parentElement.querySelector('.toggle-icon');
                    if (otherIcon) {
                        otherIcon.classList.remove('rotated');
                        otherIcon.style.transform = 'rotate(0deg)';
                    }
                }
            });
        } else {
            // If no subcategories, navigate to the category page
            window.location.href = event.currentTarget.getAttribute('href');
        }
    }
</script>
</body>
</html>