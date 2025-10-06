<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login - Sanskrita</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Playfair+Display:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary-color: #390202;       /* Deep Maroon */
            --secondary-gold-1: #d6b050;   /* Rich Gold */
            --secondary-gold-2: #b18934;   /* Bronze Gold */
            --secondary-gold-3: #f8d56d;   /* Bright Gold */
            --light-color: #f7efd0;        /* Soft Beige / Cream */
            --accent-color: #47142c;       /* Deep Wine */
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: var(--light-color);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        h1, h2, h3, h4, h5 {
            font-family: 'Playfair Display', serif;
            font-weight: 600;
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

        /* Container */
        .admin-login-container {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 60px 20px;
        }

        .admin-login-card {
            background: #fff;
            border-radius: 20px;
            overflow: hidden;
            display: flex;
            width: 100%;
            max-width: 1000px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.2);
        }

        /* Left - Illustration */
        .admin-illustration {
            flex: 1;
            background: linear-gradient(135deg, #f7d36d, #e6c34d, #fff3b0, #d4af37, #f7d36d);
            color: var(--primary-color);
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 40px;
            text-align: center;
        }

        .admin-icon {
            font-size: 5rem;
            margin-bottom: 20px;
            color: var(--primary-color);
        }

        .admin-illustration h2 {
            font-size: 3.5rem;
            margin-bottom: 10px;
        }

        .admin-illustration p {
            font-size: 1rem;
            opacity: 0.9;
            margin-bottom: 20px;
        }

        .admin-features {
            list-style: none;
            padding: 0;
            text-align: left;
            margin-top: 20px;
        }

        .admin-features li {
            margin-bottom: 10px;
            font-size: 0.95rem;
        }

        .admin-features i {
            color: var(--primary-color);
            margin-right: 8px;
        }

        /* Right - Form */
        .admin-login-form {
            flex: 1;
            padding: 50px;
            background: #fff;
        }

        .admin-form-header h2 {
            color: var(--primary-color);
            font-size: 1.8rem;
            margin-bottom: 15px;
            position: relative;
        }

        .admin-form-header h2::after {
            content: '';
            position: absolute;
            bottom: -8px;
            left: 50%;
            transform: translateX(-50%);
            width: 50px;
            height: 3px;
            background: var(--secondary-gold-1);
        }

        .admin-form-control {
            border-radius: 10px;
            padding: 14px;
            border: 2px solid #ddd;
            margin-bottom: 20px;
        }

        .admin-form-control:focus {
            border-color: var(--secondary-gold-1);
            box-shadow: 0 0 5px rgba(214,176,80,0.5);
        }

        .admin-login-btn {
            background: linear-gradient(135deg, var(--secondary-gold-1), var(--secondary-gold-2));
            border: none;
            border-radius: 50px;
            padding: 12px;
            font-weight: 600;
            font-size: 1.1rem;
            color: var(--primary-color);
            transition: all 0.3s ease;
        }

        .admin-login-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.3);
        }

        .security-note {
            margin-top: 15px;
            padding: 12px;
            background: var(--light-color);
            border-left: 4px solid var(--primary-color);
            font-size: 0.9rem;
        }

        .admin-form-link {
            color: var(--primary-color);
            font-weight: 500;
            text-decoration: none;
        }

        .admin-form-link:hover {
            color: var(--secondary-gold-2);
        }

        /* Responsive */
        @media (max-width: 992px) {
            .admin-login-card {
                flex-direction: column;
                max-width: 500px;
            }
            .admin-illustration { padding: 30px; }
            .admin-login-form { padding: 30px; }
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
        	<a class="navbar-brand d-flex align-items-center" href="#">
            <img src="image/Sanskrita%20logo%20black.png" alt="Logo" class="navbar-logo me-2">
        </a>
            <a class="navbar-brand" href="index.jsp">
                 Sanskrita
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="loginPage.jsp">User Login</a></li>
                    <li class="nav-item"><a class="nav-link active" href="adminLogin.jsp">Admin</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Admin Login -->
    <div class="admin-login-container">
        <div class="admin-login-card">
            
            <!-- Left: Illustration -->
            <div class="admin-illustration">
                <div class="admin-icon"><i class="fas fa-shield-alt"></i></div>
                <h2>Admin Portal</h2>
                <p>Secure access to Sanskrita administration</p>
                <ul class="admin-features">
                    <li><i class="fas fa-cog"></i> Manage products and categories</li>
                    <li><i class="fas fa-users"></i> View user accounts </li>
                    <li><i class="fas fa-chart-bar"></i> Access orders</li>
                    <li><i class="fas fa-database"></i> Full system administration</li>
                </ul>
            </div>

            <!-- Right: Form -->
            <div class="admin-login-form">
                <div class="admin-form-header">
                    <h2>Admin Login</h2>
                    <p>Access the administration dashboard</p>
                </div>

                <%
                    String errorMessage = (String) request.getAttribute("errorMessage");
                    if (errorMessage != null) {
                %>
                    <div class="alert alert-danger">
                        <i class="fas fa-exclamation-triangle me-2"></i><%= errorMessage %>
                    </div>
                <% } %>

			 <form action="adminDashboard.jsp" method="post" onsubmit="return validateAdminLogin()">
			    <input type="hidden" name="action" value="login">
			
			    <div class="mb-3">
			        <input type="text" class="form-control admin-form-control" id="adminUsername" name="username" placeholder="Admin Username" required>
			    </div>
			
			    <div class="mb-3">
			        <input type="password" class="form-control admin-form-control" id="adminPassword" name="password" placeholder="Password" required>
			    </div>
			
			    <button type="submit" class="btn admin-login-btn w-100">
			        <i class="fas fa-lock me-2"></i>Secure Login
			    </button>
			</form>

                <div class="security-note mt-3">
                    <i class="fas fa-info-circle"></i> Restricted to authorized personnel only. Activities are logged.
                </div>

                <div class="text-center mt-4">
                    <a href="loginPage.jsp" class="admin-form-link"><i class="fas fa-user me-1"></i>User Login</a>
                    <span class="text-muted"> | </span>
                    <a href="index.jsp" class="admin-form-link"><i class="fas fa-home me-1"></i>Back to Home</a>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<!-- Custom Validation -->
<script>
function validateAdminLogin() {
    const username = document.getElementById("adminUsername").value.trim();
    const password = document.getElementById("adminPassword").value.trim();

    if (username === "sanskrita" && password === "sanskrita123") {
        return true; // allow form submission
    } else {
        alert("Invalid Admin Credentials! Please try again.");
        return false; // block form submission
    }
}
</script>
    
</body>
</html>
