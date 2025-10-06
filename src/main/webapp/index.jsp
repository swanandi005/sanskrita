 <!DOCTYPE html>
<html lang="en">
<head>

    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<meta charset="UTF-8">
    
    <title>Sanskrita - Empowering Women Through Innovation</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">   
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">  
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Playfair+Display:wght@400;500;600;700&display=swap" rel="stylesheet">    
    <link href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" rel="stylesheet"/>  
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
    
<style>
    
    :root {
  /* Primary & Secondary Colors */
  --primary-color: #390202;           /* Deep Maroon */
  --secondary-gold-1: #d6b050;       /* Rich Gold */
  --secondary-gold-2: #b18934;       /* Bronze Gold */
  --secondary-gold-3: #f8d56d;       /* Bright Gold */
  --light-color: #f7efd0;             /* Soft Beige */
  --accent-color: #47142c;            /* Deep Wine */

  /* Support Colors */
  --support-brown: #6d3c1f;
  --support-gold: #c49c40;
  --support-yellow: #e8c45f;
  --neutral-light: #dbd1d1;

  /* Gradients */
  --gradient-primary: linear-gradient(135deg, var(--secondary-gold-1), var(--secondary-gold-2));
  --gradient-secondary: linear-gradient(135deg, var(--secondary-gold-3), var(--support-gold));
  --gradient-accent: linear-gradient(135deg, var(--accent-color), var(--primary-color));
  --gradient-light: linear-gradient(135deg, var(--light-color), var(--secondary-gold-3));

  /* Layout */
  --navbar-height: 70px;
}
    
     

/* ===========================
   Root Palette
   =========================== */
/* Product Section */
.products {
  padding: 15px 10px;
  background: var(--light-color);
  text-align: center;
}

.section-title {
  font-size: 3rem;
  margin-bottom: 10px;
  color: var(--primary-color);
  font-weight: bold;
  background: linear-gradient(135deg, var(--accent-color), var(--primary-color));
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
}

/* Grid: 4 per row */
.product-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 25px;
}

/* Card */
.product-card {
  position: relative;
  background: #fff;
  border-radius: 15px;
  padding: 15px;
  transition: all 0.3s ease;
  cursor: pointer;
  box-shadow: 0px 6px 15px rgba(57, 2, 2, 0.15);
  border: 2px solid var(--secondary-gold-1);
  overflow: hidden;
}

/* Image Container with overlay */
.product-card .image-container {
    position: relative;
    border-radius: 12px;
    overflow: hidden;
}

.product-card img {
    width: 100%;
    height: 180px;
    object-fit: cover;
    transition: transform 0.3s ease;
}

/* Description overlay only on image */
.product-card .image-container .description {
    position: absolute;
    bottom: 0;
    left: 0;
    right: 0;
    background: rgba(57, 2, 2, 0.85);
    color: #fff;
    padding: 10px;
    font-size: 0.85rem;
    opacity: 0;
    transition: opacity 0.3s ease;
    text-align: left;
    line-height: 1.3rem;
}

/* Show overlay on hover */
.product-card .image-container:hover img {
    transform: scale(1.05);
}

.product-card .image-container:hover .description {
    opacity: 1;
}
 

/* Product Name & Price */
.product-card h3 {
  color: var(--accent-color);
  font-size: 1.1rem;
  margin: 10px 0 5px;
}

.product-card .price {
    color: var(--secondary-gold-2);
    font-weight: bold;
    font-family: 'Poppins', sans-serif; 
}
/* Card Hover */
.product-card:hover {
  transform: translateY(-6px);
  border-color: var(--secondary-gold-2);
  box-shadow: 0px 8px 20px rgba(71, 20, 44, 0.25);
}

/* Three dots position (optional) */
.product-card .dots {
  position: absolute;
  top: 10px;
  right: 10px;
  font-size: 20px;
  color: var(--primary-color);
  user-select: none;
}


/* ===========================
   Global
   =========================== */
body {
    font-family: 'Poppins', sans-serif;
    line-height: 1.6;
    color: #333;
    overflow-x: hidden;
    background: #f7efd0; /* Updated background */
}

h1, h2, h3, h4, h5 {
    font-family: 'Playfair Display', serif;
    font-weight: 600;
}

/* ===========================
   Navbar
   =========================== */
.navbar {
    background-color: rgba(255, 255, 255, 0.95);
    transition: all 0.3s ease;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.navbar.scrolled {
    background-color: rgba(255, 255, 255, 0.98);
    padding: 0.5rem 0;
    box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
}

.navbar-brand {
    font-family: 'Playfair Display', serif;
    font-weight: 700;
    font-size: 2.5rem;
    color: #640606;
    margin-left: -20px;
    margin-bottom: -10px;
    margin-top: -10px;
}

.navbar-nav .nav-link {
    color: #333 !important;
    font-weight: 500;
    margin: 0 0.5rem;
    transition: color 0.3s ease;
    position: relative;
}

.navbar-nav .nav-link::after {
    content: '';
    position: absolute;
    width: 0;
    height: 1px;
    bottom: 0;
    left: 0;
    background: var(--gradient-primary);
    transition: width 0.3s ease;
}

.navbar-nav .nav-link:hover::after,
.navbar-nav .nav-link.active::after {
    width: 100%;
}

.navbar-nav .nav-link:hover {
    color: var(--secondary-gold-2) !important;
}

/* ===========================
   Mission Section
   =========================== */
.mission-section {
    padding: 100px 0;
    background: var(--gradient-accent);
}

.mission-section h2 {
    color: white;
    font-weight: 700;
    margin-bottom: 2rem;
    position: relative;
}

.mission-section h2::after {
    content: '';
    position: absolute;
    bottom: -10px;
    left: 50%;
    transform: translateX(-50%);
    width: 80px;
    height: 4px;
    background: var(--gradient-primary);
    border-radius: 2px;
}

.mission-text {
    font-size: 1.2rem;
    color: white;
    max-width: 800px;
    margin: 0 auto;
    line-height: 1.8;
}

/* ===========================
   Testimonials
   =========================== */
.testimonials-section {
    padding: 100px 0;
    background: var(--gradient-light);
}

.testimonial-card {
    background: white;
    border-radius: 15px;
    padding: 30px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.1);
    margin: 15px;
    position: relative;
}

.testimonial-card::before {
    content: '"';
    font-size: 5rem;
    color: #f0e6e6;
    position: absolute;
    top: -10px;
    left: 20px;
    font-family: serif;
}

.testimonial-text {
    font-style: italic;
    margin-bottom: 20px;
}

.testimonial-author {
    display: flex;
    align-items: center;
}

.author-img {
    width: 50px;
    height: 50px;
    border-radius: 50%;
    margin-right: 15px;
    background-size: cover;
    background-position: center;
}

/* ===========================
   Team Section
   =========================== */
.team-section {
    padding: 80px 20px;
    max-width: 1550px;
    margin: 0 auto;

}

.section-header {
    text-align: center;
    margin-bottom: 80px;
}

.section-header h2 {
    font-family: 'Playfair Display', serif;
    font-size: 2.5rem;
    color: var(--primary-color);
    margin-bottom: 15px;
    position: relative;
    display: inline-block;
}

.section-header h2::after {
    content: '';
    position: absolute;
    bottom: -10px;
    left: 50%;
    transform: translateX(-50%);
    width: 80px;
    height: 4px;
    background: var(--gradient-primary);
    border-radius: 2px;
}

.section-header p {
    font-size: 1.1rem;
    color: #666;
    max-width: 700px;
    margin: 0 auto;
}

.team-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 15px;
    margin-top: 40px;
    margin-bottom: 40px;
}

.team-card {
    background: white;
    border-radius: 15px;
    overflow: hidden;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
    transition: all 0.3s ease;
    text-align: center;
    padding: 30px 20px;
    position: relative;
}

.team-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.15);
}

.university-card {
    grid-column: 1 / -1;
    background: url('image/SNDT_bg.png');
    color: white;
    padding: 40px 30px;
    background-size: cover;
    position: relative;
}

.university-card::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0, 0, 0, 0.2);
}

.profile-image {
    width: 120px;
    height: 120px;
    border-radius: 50%;
    margin: 0 auto 20px;
    background: var(--light-color);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 2.5rem;
    color: var(--primary-color);
    position: relative;
    overflow: hidden;
}

.profile-image::before {
    content: '';
    position: absolute;
    width: 100%;
    height: 100%;
    background: rgba(255, 255, 255, 0.3);
    border-radius: 50%;
    z-index: 1;
}

.team-card h3 {
    font-size: 1.4rem;
    margin-bottom: 5px;
    color: var(--primary-color);
    font-weight: 600;
}

.team-card h4 {
    font-size: 1rem;
    color: var(--accent-color);
    margin-bottom: 15px;
    font-weight: 500;
}

.team-card p {
    font-size: 0.95rem;
    color: #666;
    line-height: 1.6;
}

.role-badge {
    display: inline-block;
    background: var(--secondary-gold-3);
    color: var(--accent-color);
    padding: 5px 15px;
    border-radius: 20px;
    font-size: 0.85rem;
    font-weight: 500;
    margin-top: 10px;
}

.acknowledgement {
    text-align: center;
    margin-top: 50px;
    padding: 30px;
    background: var(--light-color);
    border-radius: 15px;
    border-left: 4px solid var(--primary-color);
}

.acknowledgement p {
    font-size: 1.1rem;
    color: #555;
    font-style: italic;
}

/* ===========================
   Footer
   =========================== */
.footer {
    background-color: var(--primary-color);
    color: white;
    padding: 60px 0 30px 0;
}

.footer h5 {
    font-weight: 600;
    margin-bottom: 1.5rem;
}

.footer a {
    color: #ccc;
    text-decoration: none;
    transition: color 0.3s ease;
}

.footer a:hover {
    color: white;
}

.footer-bottom {
    border-top: 1px solid rgba(255,255,255,0.1);
    padding-top: 30px;
    margin-top: 40px;
    text-align: center;
    color: #ccc;
}

.social-links a {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 40px;
    height: 40px;
    border-radius: 50%;
    background: rgba(255,255,255,0.1);
    margin-right: 10px;
    transition: all 0.3s ease;
}

.social-links a:hover {
    background: rgba(255,255,255,0.2);
    transform: translateY(-3px);
}

/* ===========================
   Responsive
   =========================== */
@media (max-width: 768px) {
    .hero-content h1 {
        font-size: 2.5rem;
    }

    .hero-content p {
        font-size: 1.1rem;
    }

    .hero-section {
        background-attachment: scroll;
    }

    .mission-section,
    .departments-section,
    .testimonials-section {
        padding: 60px 0;
    }
}

@media (max-width: 576px) {
    .hero-content h1 {
        font-size: 2rem;
    }

    .hero-content p {
        font-size: 1rem;
    }

    .department-card {
        margin-bottom: 2rem;
    }
}

.navbar-logo {
    width: 50px;
    height: 50px;
    object-fit: cover;
    border-radius: 50%;
}

.welcome-banner {
  width: 100%;
  max-width: 1920px;   
  margin: 0 auto;
}

.welcome-banner img {
  width: 100%;         
  height: 150px;      
  display: block;
  margin-top: 70px;
}


    </style>
</head>
<body>
	
	<div class="welcome-banner">
  <img src="image/SanskritaBanner01.png" alt="Welcome Banner">
</div>
	
    <nav class="navbar navbar-expand-lg navbar-light fixed-top">
        <div class="container">
        	<a class="navbar-brand d-flex align-items-center" href="#">
        		<img src="image/Sanskrita%20logo%20black.png" alt="Logo" class="navbar-logo me-2" style="margin-left: -60px; ">
     		 </a>
            <a class="navbar-brand" href="#">
               Sanskrita
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link active" href="#home">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="services.jsp"> Services</a></li> 
                    <li class="nav-item"><a class="nav-link" href="userProducts.jsp">Products</a></li>                  
                    <li class="nav-item"><a class="nav-link" href="loginPage.jsp">User Login</a></li>
                    <li class="nav-item"><a class="nav-link" href="adminLogin.jsp">Admin Login</a></li>
                </ul>
            </div>
        </div>
    </nav>
    
    <section class="products" id="products">
  <div class="container">
    <h2 class="section-title">Our Products</h2>
    <div class="product-grid">

<div class="product-card" onclick="window.location.href='userProducts.jsp'">
    <div class="image-container">
        <img src="image/candle.jpg" alt="Fastive Candle Holder">
        <div class="description">Elegant candle holder, perfect for festive occasions and home decor.</div>
    </div>
    <h3>Fastive Candle Holder</h3>
    <p class="price">₹200.00</p>
    <div class="dots">⋮</div>
</div>

<div class="product-card" onclick="window.location.href='userProducts.jsp'">
    <div class="image-container">
        <img src="image/Royal%20Elachi.jpg" alt="Royal Elachi">
        <div class="description">Premium royal elachi (cardamom) with rich aroma and flavor for sweets and beverages.</div>
    </div>
    <h3>Royal Elachi</h3>
    <p class="price">₹135.00</p>
    <div class="dots">⋮</div>
</div>

<div class="product-card" onclick="window.location.href='userProducts.jsp'">
    <div class="image-container">
        <img src="image/velour.jpg" alt="Velour Rasmalai">
        <div class="description">Delicious velour rasmalai with soft texture and authentic taste.</div>
    </div>
    <h3>Velour Rasmalai</h3>
    <p class="price">₹137.00</p>
    <div class="dots">⋮</div>
</div>

<div class="product-card" onclick="window.location.href='userProducts.jsp'">
    <div class="image-container">
        <img src="image/classic%20coffee.jpg" alt="Classic Coffee">
        <div class="description">Classic coffee blend with bold aroma and smooth taste.</div>
    </div>
    <h3>Classic Coffee</h3>
    <p class="price">₹210.00</p>
    <div class="dots">⋮</div>
</div>

<div class="product-card" onclick="window.location.href='userProducts.jsp'">
    <div class="image-container">
        <img src="image/ProteinBar.jpg" alt="Protein Bar">
        <div class="description">Nutritious protein bar packed with energy, perfect for a healthy lifestyle.</div>
    </div>
    <h3>Protein Bar</h3>
    <p class="price">₹100.00</p>
    <div class="dots">⋮</div>
</div>

<div class="product-card" onclick="window.location.href='userProducts.jsp'">
    <div class="image-container">
        <img src="image/Phool%20chandan%20Soap.jpg" alt="Phool Chandan Soap">
        <div class="description">Natural Phool Chandan soap made with sandalwood essence for soft and glowing skin.</div>
    </div>
    <h3>Phool Chandan Soap</h3>
    <p class="price">₹90.00</p>
    <div class="dots">⋮</div>
</div>

<div class="product-card" onclick="window.location.href='userProducts.jsp'">
    <div class="image-container">
        <img src="image/Festive%20Poshan.jpg" alt="Festive Poshan">
        <div class="description">Festive Poshan – a healthy snack mix full of nutrients and festive flavors.</div>
    </div>
    <h3>Festive Poshan</h3>
    <p class="price">₹40.00</p>
    <div class="dots">⋮</div>
</div>

<div class="product-card" onclick="window.location.href='userProducts.jsp'">
    <div class="image-container">
        <img src="image/Figh%20Fiber.jpg" alt="Figh Fiber">
        <div class="description">High-fiber food product to support digestion and a balanced diet.</div>
    </div>
    <h3>Figh Fiber</h3>
    <p class="price">₹60.00</p>
    <div class="dots">⋮</div>
</div>


    </div>
  </div>
</section>
  
    <section id="mission" class="mission-section">
        <div class="container">
            <div class="row">
                <div class="col-lg-12 text-center">
                    <h2 data-aos="fade-up">Our Mission</h2>
                    <p class="mission-text" data-aos="fade-up" data-aos-delay="100">
                        At Sanskrita, we are dedicated to empowering women through education, innovation, and creativity. 
                        Our platform serves as a showcase for exceptional student work across various departments, 
                        fostering an environment that encourages independence, critical thinking, and professional growth. 
                        We believe in nurturing talent, celebrating achievements, and creating opportunities for women 
                        to excel in their chosen fields while building a supportive community of learners and leaders.
                    </p>
                </div>
            </div>
        </div>
    </section>
    
     <section class="team-section">
        <div class="section-header">
            <h2>Our Team</h2>
            <p>This project was made possible with the guidance and dedication of our mentors and the efforts of our team.</p>
        </div>
        
        <div class="team-grid">
             <div class="team-card university-card">
                <div class="profile-image">
                    <i class="fas fa-university"></i>
                </div>
                <h3 style=" color: #0d1b4c;  
                            background: rgba(255, 255, 255, 0.7);  
                            padding: 10px 20px;
                            border-radius: 8px;
                            font-size: 2.5rem;
                            font-weight: bold;
                            text-shadow: 1px 1px 4px rgba(0, 0, 0, 0.4); 
                            display: inline-block;">SNDT Arts and Commerce College For Women, Pune</h3>
                <h4>Institutional Support</h4>
                <p style=" color: #fff; 
                           text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.7); font-weight: bold; " >We extend our sincere gratitude to SNDT Women's University for providing the platform and resources that made this project possible.</p>
                <div class="role-badge">Academic Institution</div>
            </div>

            <div class="team-card">
                <div class="profile-image">
                    <i class="fas fa-user-tie"></i>
                </div>
                <h3>Prof.Dr.Bharat Vhankate</h3>
                <h4>Principal</h4>
                <p>We respectfully acknowledge our Principal Sir for his unwavering support and encouragement throughout the duration of this project.</p>
                <div class="role-badge">Leadership</div>
            </div>

            <div class="team-card">
                <div class="profile-image">
                    <i class="fas fa-chalkboard-teacher"></i>
                </div>
                <h3>Roslin Barretto</h3>
                <h4>Project Management</h4>
                <p>For her exceptional guidance in managing the project timeline, resources, and ensuring we stayed on track to meet our objectives.</p>
                <div class="role-badge">Project Guide</div>
            </div>
            
            <div class="team-card">
                <div class="profile-image">
                    <i class="fas fa-book-reader"></i>
                </div>
                <h3>Ashwinee Dhaybar</h3>
                <h4>Resource Gathering</h4>
                <p>For her invaluable assistance in gathering essential resources and references that formed the foundation of our research.</p>
                <div class="role-badge">Resource Guide</div>
            </div>
            
            <div class="team-card">
                <div class="profile-image">
                    <i class="fas fa-book-open"></i>
                </div>
                <h3>Bharti Deshmukh</h3>
                <h4>Resource Gathering</h4>
                <p>For her dedicated efforts in collecting and organizing the materials needed to bring this project to fruition.</p>
                <div class="role-badge">Resource Guide</div>
            </div>

            <div class="team-card">
                <div class="profile-image">
                    <i class="fas fa-laptop-code"></i>
                </div>
                <h3>Swanandi Jadhav</h3>
                <h4>Developer</h4>
                <p>For conceptualizing, designing, and developing this platform with dedication and technical expertise.</p>
                <div class="role-badge">Student Developer</div>
            </div>
        </div>
        
        <div class="acknowledgement">
            <p>We extend our heartfelt gratitude to all our mentors and the institution for their invaluable support in making this project a success.</p>
        </div>
    </section>

      <section id="testimonials" class="testimonials-section">
        <div class="container">
            <h2 class="text-center mb-5" data-aos="fade-up">What Our Students Say</h2>
            <div class="row">
                <div class="col-md-4" data-aos="fade-up" data-aos-delay="100">
                    <div class="testimonial-card">
                        <p class="testimonial-text">"Sanskrita provided me the platform to showcase my art to a wider audience. The support and encouragement I received helped me start my own art studio."</p>
                        <div class="testimonial-author">
                            <div class="author-img" style="background-image: url('https://images.unsplash.com/photo-1494790108755-2616b612b786?ixlib=rb-4.0.3&auto=format&fit=crop&w=100&q=80');"></div>
                            <div>
                                <h6>Priya Sharma</h6>
                                <p>Fine Arts Graduate</p>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4" data-aos="fade-up" data-aos-delay="200">
                    <div class="testimonial-card">
                        <p class="testimonial-text">"The Computer Science department helped me develop my coding skills. My project on women's safety apps got recognition and funding for further development."</p>
                        <div class="testimonial-author">
                            <div class="author-img" style="background-image: url('https://images.unsplash.com/photo-1534751516642-a1af1ef26a56?ixlib=rb-4.0.3&auto=format&fit=crop&w=100&q=80');"></div>
                            <div>
                                <h6>Anita Verma</h6>
                                <p>Computer Science Student</p>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-4" data-aos="fade-up" data-aos-delay="300">
                    <div class="testimonial-card">
                        <p class="testimonial-text">"Through the Home Science department, I learned sustainable practices that I now implement in my community. Sanskrita empowered me to make a difference."</p>
                        <div class="testimonial-author">
                            <div class="author-img" style="background-image: url('https://images.unsplash.com/photo-1544005313-94ddf0286df2?ixlib=rb-4.0.3&auto=format&fit=crop&w=100&q=80');"></div>
                            <div>
                                <h6>Meera Patel</h6>
                                <p>Home Science Graduate</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>


    <footer class="footer">
        <div class="container">
            <div class="row">
                <div class="col-lg-4 col-md-6 mb-4">
                    <h5><i class="fas fa-gem me-2"></i>Sanskrita</h5>
                    <p>Empowering women through education, innovation, and excellence. Join us in creating a brighter future for all.</p>
                    <div class="social-links">
                        <a href="#"><i class="fab fa-facebook-f"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                        <a href="#"><i class="fab fa-linkedin-in"></i></a>
                        <a href="#"><i class="fab fa-youtube"></i></a>
                    </div>
                </div>
                <div class="col-lg-2 col-md-6 mb-4">
                    <h5>Quick Links</h5>
                    <ul class="list-unstyled">
                        <li><a href="#home">Home</a></li>
                        <li><a href="#mission">Mission</a></li>

                        <li><a href="#products">Products</a></li>
                        <li><a href="#testimonials">Testimonials</a></li>
                    </ul>
                </div>
                <div class="col-lg-3 col-md-6 mb-4">
                    <h5>Departments</h5>
                    <ul class="list-unstyled">
                        <li><a href="#">Home Science</a></li>
                        <li><a href="#">Fine Arts</a></li>
                        <li><a href="#">Computer Science</a></li>
                        <li><a href="#">Commerce</a></li>
                        <li><a href="#">Music & Performing Arts</a></li>
                    </ul>
                </div>
                <div class="col-lg-3 col-md-6 mb-4">
                    <h5>Contact Info</h5>
                    <ul class="list-unstyled">
                        <li><i class="fas fa-map-marker-alt me-2"></i>123 Education Street, Knowledge City</li>
                        <li><i class="fas fa-phone me-2"></i>+1 (555) 123-4567</li>
                        <li><i class="fas fa-envelope me-2"></i>info@sanskrita.edu</li>
                        <li><i class="fas fa-clock me-2"></i>Mon-Fri: 9:00 AM - 5:00 PM</li>
                    </ul>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2025 Sanskrita. All rights reserved. | Designed with <i class="fas fa-heart text-danger"></i> for empowering women through innovation.</p>
            </div>
        </div>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- AOS JS -->
    <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
    
    <!-- Custom JS -->
    <script>
        // Initialize AOS
        AOS.init({
            duration: 1000,
            once: true,
            offset: 100
        });
        
        // Navbar scroll effect
        window.addEventListener('scroll', function() {
            const navbar = document.querySelector('.navbar');
            if (window.scrollY > 50) {
                navbar.classList.add('scrolled');
            } else {
                navbar.classList.remove('scrolled');
            }
        });
        
        // Smooth scrolling for anchor links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    });
                }
            });
        });
        
        // Animate statistics counters
        function animateCounter() {
            const counters = document.querySelectorAll('.stat-number');
            const speed = 200;
            
            counters.forEach(counter => {
                const updateCount = () => {
                    const target = +counter.getAttribute('data-count');
                    const count = +counter.innerText;
                    
                    const inc = target / speed;
                    
                    if (count < target) {
                        counter.innerText = Math.ceil(count + inc);
                        setTimeout(updateCount, 1);
                    } else {
                        counter.innerText = target;
                    }
                };
                
                updateCount();
            });
        }
        
        // Check if element is in viewport
        function isInViewport(element) {
            const rect = element.getBoundingClientRect();
            return (
                rect.top >= 0 &&
                rect.left >= 0 &&
                rect.bottom <= (window.innerHeight || document.documentElement.clientHeight) &&
                rect.right <= (window.innerWidth || document.documentElement.clientWidth)
            );
        }
        
        // Animate counters when in viewport
        let countersAnimated = false;
        window.addEventListener('scroll', function() {
            const statisticsSection = document.querySelector('.statistics-section');
            if (isInViewport(statisticsSection) && !countersAnimated) {
                animateCounter();
                countersAnimated = true;
            }
        });
        
        // Add active class to navigation links based on scroll position
        window.addEventListener('scroll', function() {
            const sections = document.querySelectorAll('section');
            const navLinks = document.querySelectorAll('.navbar-nav .nav-link');
            
            let current = '';
            
            sections.forEach(section => {
                const sectionTop = section.offsetTop;
                const sectionHeight = section.clientHeight;
                if (scrollY >= (sectionTop - 200)) {
                    current = section.getAttribute('id');
                }
            });
            
            navLinks.forEach(link => {
                link.classList.remove('active');
                if (link.getAttribute('href') === '#' + current) {
                    link.classList.add('active');
                }
            });
        });
        
     // Simple animation on scroll
        document.addEventListener('DOMContentLoaded', function() {
            const teamCards = document.querySelectorAll('.team-card');
            
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.style.opacity = 1;
                        entry.target.style.transform = 'translateY(0)';
                    }
                });
            }, { threshold: 0.1 });
            
            teamCards.forEach(card => {
                card.style.opacity = 0;
                card.style.transform = 'translateY(20px)';
                card.style.transition = 'all 0.6s ease';
                observer.observe(card);
            });
        });

    </script>
</body>
</html>