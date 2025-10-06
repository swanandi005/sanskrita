 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Sanskrita - Empowering Women Through Innovation</title>
    
    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <!-- Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Playfair+Display:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
    :root {
      --primary-color: #390202; 
      --secondary-gold-1: #d6b050;
      --secondary-gold-2: #b18934;
      --secondary-gold-3: #f8d56d;
      --light-color: #f7efd0;
      --accent-color: #47142c;
      --navbar-height: 70px;
    }

    body {
      font-family: 'Poppins', sans-serif;
      background: #f7efd0;
      margin: 0;
      padding: 0;
      overflow-x: hidden;
    }

    h1, h2, h3, h4, h5 {
      font-family: 'Playfair Display', serif;
      font-weight: 600;
    }

    /* Navbar */
    .navbar {
      background-color: #ffffff !important;
      transition: all 0.3s ease;
      box-shadow: 0 2px 10px rgba(0,0,0,0.08);
      height: var(--navbar-height);
    }

    .navbar.scrolled {
      background-color: #ffffff !important;
      padding: 0.4rem 0;
      box-shadow: 0 5px 20px rgba(0,0,0,0.12);
    }

    .navbar-brand {
      font-family: 'Playfair Display', serif;
      font-weight: 700;
      font-size: 2rem;
      color: var(--primary-color) !important;
      margin-left: -10px;
    }

    .navbar-nav .nav-link {
      color: #333 !important;
      font-weight: 500;
      margin: 0 0.5rem;
      position: relative;
      transition: color 0.3s ease;
    }

    .navbar-nav .nav-link::after {
      content: '';
      position: absolute;
      width: 0;
      height: 2px;
      bottom: -3px;
      left: 0;
      background: linear-gradient(135deg, var(--secondary-gold-1), var(--secondary-gold-2));
      transition: width 0.3s ease;
    }

    .navbar-nav .nav-link:hover::after,
    .navbar-nav .nav-link.active::after {
      width: 100%;
    }

    .navbar-nav .nav-link:hover {
      color: var(--secondary-gold-2) !important;
    }

    /* Logo */
    .navbar-logo {
      width: 50px;
      height: 50px;
      border-radius: 50%;
      object-fit: cover;
    }
    
    

    

    .center-image {
    max-width: 100%;         /* responsive scaling */
    max-height: 90vh;        /* fit within viewport, leaving some space for navbar */
    object-fit: contain;     /* show the whole image without cropping */
    border: 3px solid var(--primary-color);
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.15);
    display: block;
    margin: 0 auto;
}

.image-section {
    display: flex;
    justify-content: center;
    align-items: center;
    padding: calc(var(--navbar-height) + 20px) 20px 40px; /* leave space for navbar */
    min-height: 100vh; /* ensures image section fills screen height */
}

    
    </style>
</head>
<body>

   

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light fixed-top">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center" href="#">
                <img src="image/Sanskrita%20logo%20black.png" alt="Logo" class="navbar-logo me-2">
            </a>
            <a class="navbar-brand" href="#">Sanskrita</a>
            
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link active" href="index.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="services.jsp">Services</a></li>
                    <li class="nav-item"><a class="nav-link" href="userProducts.jsp">Products</a></li>
                    <li class="nav-item"><a class="nav-link" href="loginPage.jsp">User Login</a></li>
                    <li class="nav-item"><a class="nav-link" href="adminLogin.jsp">Admin Login</a></li>
                </ul>
            </div>
        </div>
    </nav>
    
     <section class="image-section d-flex justify-content-center align-items-center">
        <div class="image-wrapper">
            <img src="image/_launching%20banner.png" alt="Launching Soon Banner" class="center-image">
        </div>
    </section>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
 