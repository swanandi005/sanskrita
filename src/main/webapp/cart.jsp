 <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%> 
<%@ page import="java.util.List" %>
<%@ page import="com.code.dao.CartDAO" %>
<%@ page import="com.code.entity.CartItem, com.code.entity.Product" %>
<%@ page import="com.code.database.DBConnect" %>

<%
    Integer userId = (Integer) session.getAttribute("userId");
    if (userId == null) {
        response.sendRedirect("loginPage.jsp");
        return;
    }

    CartDAO cartDAO = new CartDAO();
    List<CartItem> cartItems = cartDAO.getCartItems(userId);

    double cartTotal = 0;
    int totalItems = 0;
    for (CartItem item : cartItems) {
        Product p = item.getProduct();
        cartTotal += p.getPrice() * item.getQuantity();
        totalItems += item.getQuantity();
    }

    String success = request.getParameter("success"); // show message only after checkout
    String cartSuccess = request.getParameter("cartSuccess"); // show message after adding item
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Your Cart - Sanskrita</title>
    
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
    --primary-blue: #390202; /* primary color */
    --secondary-blue: #d6b050; /* secondary color */
    --light-blue: #f8d56d; /* secondary light */
    --primary-purple: #b18934; /* secondary darker */
    --light-purple: #e8c45f; /* supporting color */
    --accent-pink: #5e1f3c; /* accent 5% */
    --light-pink: #c49c40; /* supporting color */
    --gradient-blue: linear-gradient(135deg, var(--primary-blue), var(--primary-purple));
    --gradient-purple: linear-gradient(135deg, var(--primary-purple), var(--accent-pink));
    --gradient-light: linear-gradient(135deg, #f7d36d, #e6c34d, #fff3b0, #d4af37, #f7d36d);
    --navbar-height: 70px;
}

body {
    font-family: 'Poppins', sans-serif;
    background: #f7e6b2;
    min-height: 100vh;
    color: #390202;
}

h1, h2, h3, h4, h5 {
    font-family: 'Playfair Display', serif;
    font-weight: 600;
}

/* Navbar Styles */
.navbar {
    background-color: rgba(255, 255, 255, 0.95);
    transition: all 0.3s ease;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    padding: 1rem 0;
    height: var(--navbar-height);
}

.navbar.scrolled {
    background-color: rgba(255, 255, 255, 0.98);
    padding: 0.5rem 0;
    box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
}

.navbar-brand {
    font-family: 'Playfair Display', serif;
    font-weight: 700;
    font-size: 1.8rem;
    background: var(--primary-blue);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
}

.navbar-nav .nav-link {
    color: #390202 !important;
    font-weight: 500;
    margin: 0 0.5rem;
    transition: color 0.3s ease;
    position: relative;
    display: flex;
    align-items: center;
}

.navbar-nav .nav-link i {
    margin-right: 8px;
}

.navbar-nav .nav-link::after {
    content: '';
    position: absolute;
    width: 0;
    height: 2px;
    bottom: 0;
    left: 0;
    background: var(--gradient-blue);
    transition: width 0.3s ease;
}

.navbar-nav .nav-link:hover::after,
.navbar-nav .nav-link.active::after {
    width: 100%;
}

.navbar-nav .nav-link:hover {
    color: var(--primary-blue) !important;
}

.cart-count {
    background: var(--accent-pink);
    color: white;
    font-size: 0.8rem;
    border-radius: 50%;
    padding: 2px 6px;
    vertical-align: top;
    margin-left: 5px;
}

/* Cart Hero Section */
.cart-hero {
    background: var(--gradient-light);
    padding: 70px 0 30px;
    margin-top: 30px;
}

.cart-hero h1 {
    color: var(--primary-blue);
    font-size: 2.5rem;
    margin-bottom: 1rem;
}

.cart-hero p {
    font-size: 1.2rem;
    color: #6d3c1f;
}

/* Cart Content */
.cart-content {
    padding: 50px 0;
}

/* Cart Items Container */
.cart-items-container {
    background: white;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    overflow: hidden;
}

.cart-table-header {
    background: #390202;
    color: white;
    padding: 1.2rem 1.5rem;
}

.cart-table-header h3 {
    margin: 0;
    font-size: 1.5rem;
}

/* Cart Items */
.cart-item {
    display: flex;
    align-items: center;
    padding: 1.5rem;
    border-bottom: 1px solid #f1f1f1;
    transition: all 0.3s ease;
}

.cart-item:hover {
    background-color: var(--gradient-light);
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
}

.cart-item:last-child {
    border-bottom: none;
}

.cart-img {
    width: 80px;
    height: 80px;
    object-fit: cover;
    border-radius: 10px;
    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
}

.cart-item-details {
    flex: 1;
    padding: 0 1.5rem;
}

.cart-item-name {
    font-weight: 600;
    font-size: 1.2rem;
    color: var(--primary-blue);
    margin-bottom: 0.5rem;
}

.cart-item-price {
    font-weight: 600;
    color: var(--primary-blue);
    font-size: 1.1rem;
}

.qty-box {
    display: flex;
    align-items: center;
    justify-content: center;
}

.qty-btn {
    width: 35px;
    height: 35px;
    border-radius: 50%;
    border: none;
    background: var(--light-blue);
    color: var(--primary-blue);
    display: flex;
    align-items: center;
    justify-content: center;
    transition: all 0.3s ease;
}

.qty-btn:hover {
    background: var(--primary-blue);
    color: white;
    transform: scale(1.1);
}

.qty-input {
    width: 50px;
    text-align: center;
    margin: 0 10px;
    border: 1px solid #e0e0e0;
    border-radius: 8px;
    padding: 5px;
    font-weight: 600;
}

.cart-item-subtotal {
    font-weight: 700;
    font-size: 1.2rem;
    color: var(--primary-blue);
    min-width: 100px;
    text-align: right;
}

.remove-btn {
    background: transparent;
    border: none;
    color: #dc3545;
    font-size: 1.5rem;
    transition: all 0.3s ease;
    width: 40px;
    height: 40px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
}

.remove-btn:hover {
    background: #f8d56d;
    transform: scale(1.1);
}

/* Order Summary */
.order-summary {
    background: white;
    border-radius: 15px;
    padding: 2rem;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    height: fit-content;
    position: sticky;
    top: 100px;
}

.order-summary h3 {
    color: var(--primary-blue);
    margin-bottom: 1.5rem;
    position: relative;
}

.order-summary h3::after {
    content: '';
    position: absolute;
    bottom: -10px;
    left: 0;
    width: 60px;
    height: 4px;
    background: var(--gradient-blue);
    border-radius: 2px;
}

.summary-line {
    display: flex;
    justify-content: space-between;
    margin: 1rem 0;
    padding-bottom: 0.5rem;
    border-bottom: 1px solid #f1f1f1;
}

.summary-total {
    font-weight: 700;
    font-size: 1.3rem;
    color: var(--primary-blue);
    border-bottom: none;
    margin-top: 1.5rem;
}

.checkout-btn {
    background: var(--gradient-blue);
    color: white;
    border: none;
    border-radius: 25px;
    padding: 12px 20px;
    font-weight: 600;
    width: 100%;
    transition: all 0.3s ease;
    margin-top: 1.5rem;
    box-shadow: 0 5px 15px rgba(57,2,2,0.4);
}

.checkout-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(57,2,2,0.6);
}

/* Empty Cart */
.empty-cart {
    text-align: center;
    padding: 4rem 2rem;
    background: white;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
}

.empty-cart i {
    font-size: 4rem;
    color: var(--light-blue);
    margin-bottom: 1.5rem;
}

.empty-cart h3 {
    color: var(--primary-blue);
    margin-bottom: 1rem;
}

.empty-cart p {
    color: #6d3c1f;
    margin-bottom: 2rem;
}

.btn-primary {
    background: var(--gradient-blue);
    border: none;
    border-radius: 25px;
    padding: 10px 25px;
    font-weight: 600;
    transition: all 0.3s ease;
}

.btn-primary:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(57,2,2,0.6);
}

/* Success Message */
.message-box {
    background: white;
    padding: 3rem;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    text-align: center;
    margin: 2rem auto;
    max-width: 600px;
}

.message-box i {
    font-size: 4rem;
    color: var(--secondary-blue);
    margin-bottom: 1.5rem;
}

.message-box h1 {
    color: var(--primary-blue);
    margin-bottom: 1rem;
}

.message-box p {
    font-size: 1.1rem;
    color: #6d3c1f;
    margin-bottom: 2rem;
}

.btn-msg {
    display: inline-block;
    padding: 2px 10px;
    background: var(--gradient-blue);
    color: white;
    text-decoration: none;
    border-radius: 25px;
    font-weight: 600;
    margin: 5px;
    transition: all 0.3s ease;
}

.btn-msg:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(57,2,2,0.6);
    color: white;
}

/* Alert */
.alert-success {
    background: var(--light-purple);
    color: var(--primary-blue);
    border: none;
    border-radius: 10px;
    padding: 1rem 1.5rem;
    margin-top: 1.5rem;
}

/* Responsive Styles */
@media (max-width: 768px) {
    .cart-hero {
        padding: 80px 0 30px;
    }
    
    .cart-hero h1 {
        font-size: 2rem;
    }
    
    .cart-content {
        padding: 30px 0;
    }
    
    .order-summary {
        position: static;
        margin-top: 2rem;
    }
    
    .cart-item {
        flex-direction: column;
        text-align: center;
        padding: 1rem;
    }
    
    .cart-item-details {
        padding: 1rem 0;
    }
    
    .cart-item-subtotal {
        text-align: center;
        margin: 1rem 0;
    }
    
    .qty-box {
        justify-content: center;
        margin: 1rem 0;
    }
}

@media (max-width: 576px) {
    .cart-img {
        width: 60px;
        height: 60px;
    }
    
    .qty-input {
        width: 40px;
        margin: 0 5px;
    }
    
    .navbar-brand {
        font-size: 1.5rem;
    }
    
    .message-box {
        padding: 2rem 1rem;
    }
}
.navbar-logo { height: 50px; width: auto; object-fit: contain; }

    </style>
</head>
<body>
   <!-- Navbar -->
<nav class="navbar navbar-expand-lg fixed-top">
    <div class="container">
    	<a class="navbar-brand d-flex align-items-center" href="#">
        		<img src="image/Sanskrita%20logo%20black.png" alt="Logo" class="navbar-logo me-2" style="margin-left: -60px; ">
     		 </a>
        <a class="navbar-brand" href="index.jsp">
           Sanskrita
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link <%= request.getRequestURI().contains("index.jsp") ? "active" : "" %>" href="index.jsp">Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link <%= request.getRequestURI().contains("products.jsp") ? "active" : "" %>" href="products.jsp">Products</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link active" href="cart.jsp">
                        <i class="fas fa-shopping-cart"></i> Cart
                        <span class="cart-count"><%= totalItems %></span>
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="logout.jsp">Logout</a>
                </li>
            </ul>
        </div>
    </div>
</nav>


    <!-- Cart Hero Section -->
    <section class="cart-hero">
        <div class="container">
            <h1 class="animate__animated animate__fadeInUp">Your Shopping Cart</h1>
            <p class="animate__animated animate__fadeInUp animate__delay-1s">
                Review your selected items and proceed to checkout
            </p>
        </div>
    </section>

    <!-- Success Message After Checkout -->
    <%
        if ("1".equals(success)) {
    %>
    <div class="container">
        <div class="message-box ">
            <i class="fas fa-check-circle"></i>
            <h1>Order Placed Successfully!</h1>
            <p>Your order has been confirmed and will be delivered to your registered address. You will receive a confirmation email shortly.</p>
            <a href="products.jsp" class="btn-msg">
                <i class="fas fa-shopping-bag me-2"></i>Continue Shopping
            </a>
            <a href="index.jsp" class="btn-msg">
                <i class="fas fa-home me-2"></i>Go to Home
            </a>
        </div>
    </div>
    <%
        // Reset cart count after order
        if(userId != null){
            session.removeAttribute("cartCount");
        }
    %>
    <% } %>

    <!-- Cart Content -->
    <section class="cart-content">
        <div class="container">
            <%
                if(cartItems != null && !cartItems.isEmpty()) {
            %>
            <div class="row">
                <!-- Cart Items -->
                <div class="col-lg-8">
                    <div class="cart-items-container ">
                        <div class="cart-table-header">
                            <h3><i class="fas fa-shopping-cart me-2"></i>Your Cart Items</h3>
                        </div>
                        
                        <%
                            for(CartItem item : cartItems) {
                                Product p = item.getProduct();
                        %>
                        <div class="cart-item ">
                            <img src="ImageServlet?id=<%= p.getProductId() %>" class="cart-img" 
                                 onerror="this.src='https://via.placeholder.com/300x200/4a6fa5/ffffff?text=No+Image'">
                            
                            <div class="cart-item-details">
                                <div class="cart-item-name"><%= p.getProductName() %></div>
                                <div class="cart-item-price">₹<%= String.format("%.2f", p.getPrice()) %></div>
                            </div>
                            
                            <div class="qty-box">
                                <!-- Decrease -->
                                <form action="UpdateCartServlet" method="post" class="d-inline">
                                    <input type="hidden" name="cartId" value="<%= item.getCartId() %>">
                                    <input type="hidden" name="action" value="decrease">
                                    <button type="submit" class="qty-btn">
                                        <i class="fas fa-minus"></i>
                                    </button>
                                </form>
                                <input type="number" value="<%= item.getQuantity() %>" min="1" readonly class="qty-input">
                                <!-- Increase -->
                                <form action="UpdateCartServlet" method="post" class="d-inline">
                                    <input type="hidden" name="cartId" value="<%= item.getCartId() %>">
                                    <input type="hidden" name="action" value="increase">
                                    <button type="submit" class="qty-btn">
                                        <i class="fas fa-plus"></i>
                                    </button>
                                </form>
                            </div>
                            
                            <div class="cart-item-subtotal">
                                ₹<%= String.format("%.2f", p.getPrice() * item.getQuantity()) %>
                            </div>
                            
                            <form action="RemoveItemServlet" method="post">
                                <input type="hidden" name="cartId" value="<%= item.getCartId() %>">
                                <button class="remove-btn" type="submit" title="Remove item">
                                    <i class="fas fa-times"></i>
                                </button>
                            </form>
                        </div>
                        <% } %>
                    </div>

                    <!-- Success message after adding item to cart -->
                    <%
                        if ("1".equals(cartSuccess)) {
                    %>
                    <div class="alert alert-success " role="alert">
                        <i class="fas fa-check-circle me-2"></i> Item added to cart successfully!
                    </div>
                    <%
                        }
                    %>
                </div>

                <!-- Order Summary -->
                <div class="col-lg-4">
                    <div class="order-summary ">
                        <h3><i class="fas fa-receipt me-2"></i>Order Summary</h3>
                        <div class="summary-line">
                            <span>Items (<%= totalItems %>)</span>
                            <span>₹<%= String.format("%.2f", cartTotal) %></span>
                        </div>
                        <div class="summary-line">
                            <span>Shipping</span>
                            <span>FREE</span>
                        </div>
                        <div class="summary-line">
                            <span>Tax</span>
                            <span>₹0.00</span>
                        </div>
                        <hr>
                        <div class="summary-line summary-total">
                            <span>Total Amount</span>
                            <span>₹<%= String.format("%.2f", cartTotal) %></span>
                        </div>

                        <!-- Checkout form -->
                        <form action="OrderServlet" method="post">
                            <button class="checkout-btn" type="submit">
                                <i class="fas fa-lock me-2"></i>Proceed to Checkout
                            </button>
                        </form>
                        
                        <div class="text-center mt-3">
                            <small class="text-muted">
                                <i class="fas fa-shield-alt me-1"></i>Secure checkout guaranteed
                            </small>
                        </div>
                    </div>
                </div>
            </div>
            <%
                } else { 
            %>
            <!-- Empty Cart -->
            <div class="empty-cart animate__animated animate__fadeIn">
                <i class="fas fa-shopping-cart"></i>
                <h3>Your Cart is Empty</h3>
                <p>Looks like you haven't added any items to your cart yet.</p>
                <a href="products.jsp" class="btn btn-primary">
                    <i class="fas fa-shopping-bag me-2"></i>Start Shopping
                </a>
            </div>
            <%
                }
            %>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer" style="background: var(--gradient-blue); color: white; padding: 60px 0 30px; margin-top: 50px;">
        <div class="container">
            <div class="row">
                <div class="col-lg-4 col-md-6 mb-4">
                    <h5><i class="fas fa-gem me-2"></i>Sanskrita</h5>
                    <p>Empowering women through education, innovation, and excellence.</p>
                </div>
                <div class="col-lg-2 col-md-6 mb-4">
                    <h5>Quick Links</h5>
                    <ul class="list-unstyled">
                        <li><a href="index.jsp" style="color: #ccc;">Home</a></li>
                        <li><a href="products.jsp" style="color: #ccc;">Products</a></li>
                        <li><a href="cart.jsp" style="color: #ccc;">Cart</a></li>
                    </ul>
                </div>
                <div class="col-lg-3 col-md-6 mb-4">
                    <h5>Support</h5>
                    <ul class="list-unstyled">
                        <li><a href="#" style="color: #ccc;">Shipping Info</a></li>
                        <li><a href="#" style="color: #ccc;">Returns</a></li>
                        <li><a href="#" style="color: #ccc;">Contact Us</a></li>
                    </ul>
                </div>
                <div class="col-lg-3 col-md-6 mb-4">
                    <h5>Contact Info</h5>
                    <ul class="list-unstyled">
                        <li><i class="fas fa-map-marker-alt me-2"></i>123 Education Street, City</li>
                        <li><i class="fas fa-phone me-2"></i>+1 (555) 123-4567</li>
                        <li><i class="fas fa-envelope me-2"></i>info@sanskrita.edu</li>
                    </ul>
                </div>
            </div>
            <div class="footer-bottom text-center" style="border-top: 1px solid rgba(255,255,255,0.1); padding-top: 30px; margin-top: 40px; color: #ccc;">
                <p>&copy; 2023 Sanskrita. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    
</body>
</html>