 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="java.util.*, com.code.dao.CategoryDAO, com.code.entity.Category" %>

<%
    CategoryDAO categoryDAO = new CategoryDAO();
    List<Category> mainCategories = categoryDAO.getParentCategories();
    request.setAttribute("mainCategories", mainCategories);

    List<Category> allSubcategories = categoryDAO.getAllCategories();
    request.setAttribute("allSubcategories", allSubcategories);
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Add Product - Sanskrita Admin</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>

    :root {
        --primary-dark: #0d1440;
        --primary: #1a237e;
        --primary-light: #283593;
        --accent: #3d5afe;
        --text-light: #e8eaf6;
        --text-muted: #9fa8da;
        --card-bg: rgba(255, 255, 255, 0.97);
        --sidebar-width: 260px;
        --navbar-height: 70px;
        --transition-speed: 0.3s;
        --input-border-radius: 10px;
    }

    body {
        font-family: 'Segoe UI', system-ui, sans-serif;
        background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%);
        min-height: 100vh;
    }

    .navbar-custom {
        background: linear-gradient(135deg, var(--primary-dark) 0%, var(--primary) 100%);
        height: var(--navbar-height);
        box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        padding: 0 1.5rem;
        color: #fff;
        z-index: 1030;
    }
    .navbar-custom .navbar-brand { color: #fff; font-weight: 700; font-size:1.5rem; display:flex; align-items:center; }
    .navbar-custom .navbar-brand i { margin-right: 10px; font-size:1.5rem; }
    .navbar-custom .nav-link { color: var(--text-light); font-weight:500; padding:0.5rem 1rem; border-radius:8px; transition: all var(--transition-speed); display:flex; align-items:center; }
    .navbar-custom .nav-link i { margin-right:8px; }
    .navbar-custom .nav-link:hover { background: rgba(255,255,255,0.15); color:#fff; transform: translateY(-2px); }

    .navbar-toggler { border:none; }
    .navbar-toggler:focus { box-shadow:none; }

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

   
    .content {
        margin-left: var(--sidebar-width);
        padding:2rem;
        margin-top: var(--navbar-height);
        min-height: calc(100vh - var(--navbar-height));
    }

    .form-card {
        background: var(--card-bg);
        border-radius:16px;
        padding:2rem;
        box-shadow:0 12px 30px rgba(0,0,0,0.08);
        animation: fadeIn 0.6s ease-out;
        position: relative;
    }

    .form-card h3 { color: var(--primary); font-weight:bold; margin-bottom:25px; text-align:center; }

    .form-control {
        border-radius: var(--input-border-radius);
        transition: all var(--transition-speed);
    }
    .form-control:focus {
        border-color: var(--accent);
        box-shadow: 0 0 10px rgba(61,90,254,0.2);
    }

    .btn-primary {
        background: linear-gradient(135deg, var(--primary) 0%, var(--accent) 100%);
        color:white;
        border:none;
        border-radius:12px;
        padding:12px;
        font-weight:600;
        transition: all var(--transition-speed);
    }
    .btn-primary:hover { transform: translateY(-2px); box-shadow:0 6px 15px rgba(26,35,126,0.3); }

    .image-preview {
        display:block;
        max-width:100%;
        margin-top:10px;
        border-radius:10px;
        box-shadow:0 4px 15px rgba(0,0,0,0.1);
    }

    @keyframes fadeIn { from{opacity:0; transform:translateY(20px);} to{opacity:1; transform:translateY(0);} }

    .sidebar::-webkit-scrollbar { width:6px; }
    .sidebar::-webkit-scrollbar-track { background:rgba(255,255,255,0.1); border-radius:10px; }
    .sidebar::-webkit-scrollbar-thumb { background:rgba(255,255,255,0.3); border-radius:10px; }
    .sidebar::-webkit-scrollbar-thumb:hover { background:rgba(255,255,255,0.5); }

    @media(max-width: 991px){
        .sidebar { left:-100%; }
        .sidebar.show { left:0; }
    }
</style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-custom fixed-top">
    <div class="container-fluid">
        <a class="navbar-brand" href="index.jsp"> Sanskrita</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="index.jsp"><i class="fas fa-home"></i> Home</a></li>
                <li class="nav-item"><a class="nav-link" href="admin-dashboard.jsp"><i class="fas fa-tachometer-alt"></i> Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="logout.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="sidebar" id="sidebar">
    <div class="sidebar-header">
        <h4>Sanskrita Admin</h4>
        <p>Management Portal</p>
    </div>
    <ul class="sidebar-menu">
        <li><a href="addProduct.jsp" class="active"><i class="fas fa-plus-circle"></i> Add Product</a></li>
        <li><a href="addCategory.jsp"><i class="fas fa-folder-plus"></i> Add Category</a></li>
        <li><a href="viewProduct.jsp"><i class="fas fa-box-open"></i> View Products</a></li>
        <li><a href="viewOrders.jsp"><i class="fas fa-shopping-bag"></i> View Orders</a></li>
        <li><a href="viewUsers.jsp"><i class="fas fa-user-friends"></i> View Users</a></li>
        <div class="sidebar-divider"></div>
        <li><a href="logout.jsp"><i class="fas fa-sign-out-alt"></i> Sign Out</a></li>
    </ul>
</div>

<div class="content">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-6 col-md-8">
                <div class="form-card">
                    <h3>Add New Product</h3>
                    <form action="ProductServlet" method="post" enctype="multipart/form-data">
                        <input type="hidden" name="action" value="addProduct">

                        <div class="mb-3">
                            <label class="form-label"><i class="fas fa-box"></i> Product Name</label>
                            <input type="text" class="form-control" name="product_name" placeholder="Enter product name" required>
                        </div>
                        
                        <div class="mb-3">
						    <label class="form-label"><i class="fas fa-align-left"></i> Description</label>
						    <textarea class="form-control" name="description" rows="4" placeholder="Enter product description" required></textarea>
						</div>
                        

                        <div class="mb-3">
                            <label class="form-label"><i class="fas fa-dollar-sign"></i> Price</label>
                            <input type="number" step="0.01" class="form-control" name="price" placeholder="Enter product price" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label"><i class="fas fa-list"></i> Category</label>
                            <select class="form-select" id="category_id" name="category_id" required>
                                <option value="">Select Category</option>
                                <c:forEach var="cat" items="${mainCategories}">
                                    <option value="${cat.categoryId}">${cat.categoryName}</option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="mb-3">
                            <label class="form-label"><i class="fas fa-list-alt"></i> Subcategory (Optional)</label>
                            <select class="form-select" id="subcategory_id" name="subcategory_id">
                                <option value="">None</option>
                                <c:forEach var="sub" items="${allSubcategories}">
                                    <c:if test="${sub.parentId != null}">
                                        <option value="${sub.categoryId}">${sub.categoryName}</option>
                                    </c:if>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="mb-4">
                            <label class="form-label"><i class="fas fa-image"></i> Product Image</label>
                            <input type="file" class="form-control" name="image" accept="image/*" required onchange="previewImage(event)">
                            <img id="imagePreview" class="image-preview" style="display:none;">
                        </div>

                        <button type="submit" class="btn btn-primary w-100"><i class="fas fa-plus-circle"></i> Add Product</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
  
    document.getElementById("category_id").addEventListener("change", function () {
        const categoryId = this.value;
        const subcategorySelect = document.getElementById("subcategory_id");
        subcategorySelect.innerHTML = '<option value="">None</option>';

        if (categoryId) {
            fetch("SubcategoryServlet?categoryId=" + categoryId)
                .then(response => response.json())
                .then(data => {
                    data.forEach(subcat => {
                        const option = document.createElement("option");
                        option.value = subcat.categoryId;
                        option.text = subcat.categoryName;
                        subcategorySelect.appendChild(option);
                    });
                })
                .catch(error => console.error("Error fetching subcategories:", error));
        }
    });

    function previewImage(event) {
        const reader = new FileReader();
        reader.onload = function() {
            const output = document.getElementById('imagePreview');
            output.src = reader.result;
            output.style.display = 'block';
        }
        reader.readAsDataURL(event.target.files[0]);
    }
</script>
</body>
</html>
 