<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chapters & Beyond - Home</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Google Fonts - Poppins -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <!-- Common CSS -->
    <link rel="stylesheet" href="assets/css/common.css">
    <!-- Page Specific CSS -->
    <link rel="stylesheet" href="assets/css/index.css">
</head>
<body>
<!-- Header/Navigation -->
<header class="py-3">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-md-3 mb-3 mb-md-0">
                <a href="index.jsp" class="text-decoration-none">
                    <h1 class="logo m-0">Chapters & Beyond</h1>
                </a>
            </div>
            <div class="col-md-5 mb-3 mb-md-0">
                <div class="d-flex">
                    <div class="nav-links me-3 d-none d-md-flex">
                        <a href="index.jsp" class="me-3 active">Home</a>
                        <a href="about.jsp" class="me-3">About</a>
                        <a href="products.jsp" class="me-3">Products</a>
                        <div class="dropdown d-inline-block">
                            <a href="#" class="dropdown-toggle" data-bs-toggle="dropdown">Categories</a>
                            <ul class="dropdown-menu">
                                <li><a class="dropdown-item" href="fiction.jsp">Fiction</a></li>
                                <li><a class="dropdown-item" href="non-fiction.jsp">Non-Fiction</a></li>
                                <li><a class="dropdown-item" href="historic.jsp">Historic</a></li>
                                <li><a class="dropdown-item" href="scientific.jsp">Scientific</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="d-flex justify-content-end">
                    <div class="search-container me-3">
                        <form class="d-flex position-relative">
                            <input class="form-control search-input" type="search" placeholder="Search" aria-label="Search" id="searchInput">
                            <button class="btn search-btn" type="submit">
                                <i class="fas fa-search"></i>
                            </button>
                        </form>
                    </div>
                    <div class="auth-cart">
                        <a href="login.html" class="btn btn-outline-dark me-2">
                            <i class="fas fa-user me-1"></i> Sign in/Sign up
                        </a>
                        <a href="cart.html" class="btn btn-outline-dark position-relative">
                            <i class="fas fa-shopping-cart"></i> Cart
                            <span class="cart-count">0</span>
                        </a>
                    </div>
                </div>
            </div>
        </div>
        <!-- Mobile Menu Toggle -->
        <div class="mobile-menu-toggle d-md-none mt-3">
            <button class="btn btn-outline-dark w-100" id="mobileMenuToggle">
                <i class="fas fa-bars me-2"></i> Menu
            </button>
            <div class="mobile-menu" id="mobileMenu">
                <ul class="list-unstyled p-3">
                    <li><a href="index.html" class="active">Home</a></li>
                    <li><a href="about.html">About</a></li>
                    <li><a href="products.html">Products</a></li>
                    <li class="dropdown">
                        <a href="#" class="dropdown-toggle" data-bs-toggle="dropdown">Categories</a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="fiction.html">Fiction</a></li>
                            <li><a class="dropdown-item" href="non-fiction.html">Non-Fiction</a></li>
                            <li><a class="dropdown-item" href="historic.html">Historic</a></li>
                            <li><a class="dropdown-item" href="scientific.html">Scientific</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </div>
</header>

<!-- Hero Section -->
<section class="hero-section">
    <div class="container">
        <div class="hero-content text-center">
            <h2 class="welcome-text">Welcome to</h2>
            <h1 class="brand-name">Chapters & Beyond</h1>
        </div>
    </div>
</section>

<!-- Best Selling Section -->
<section class="book-section py-5">
    <div class="container">
        <div class="section-header d-flex align-items-center mb-4">
            <a href="#" class="btn btn-outline-dark btn-sm">Best Selling <i class="fas fa-chevron-right ms-1"></i></a>
        </div>
        <div class="row" id="bestSellingBooks">
            <!-- Book 1 -->
            <div class="col-6 col-md-4 col-lg-3 mb-4">
                <div class="book-card" data-book-id="1">
                    <div class="book-img-container">
                        <img src="images/twisted-love.jpg" alt="Twisted Love" class="img-fluid book-img">
                    </div>
                    <div class="book-info">
                        <h5 class="book-title">Twisted Love</h5>
                        <p class="book-author">Ana Huang</p>
                        <p class="book-price">Rs.3340</p>
                        <button class="btn btn-sm btn-dark add-to-cart-btn w-100 mt-2">
                            <i class="fas fa-shopping-cart me-1"></i> Add to Cart
                        </button>
                    </div>
                </div>
            </div>
            <!-- Book 2 -->
            <div class="col-6 col-md-4 col-lg-3 mb-4">
                <div class="book-card" data-book-id="2">
                    <div class="book-img-container">
                        <img src="images/twisted-games.jpg" alt="Twisted Games" class="img-fluid book-img">
                    </div>
                    <div class="book-info">
                        <h5 class="book-title">Twisted Games</h5>
                        <p class="book-author">Ana Huang</p>
                        <p class="book-price">Rs.3340</p>
                        <button class="btn btn-sm btn-dark add-to-cart-btn w-100 mt-2">
                            <i class="fas fa-shopping-cart me-1"></i> Add to Cart
                        </button>
                    </div>
                </div>
            </div>
            <!-- Book 3 -->
            <div class="col-6 col-md-4 col-lg-3 mb-4">
                <div class="book-card" data-book-id="3">
                    <div class="book-img-container">
                        <img src="images/twisted-hate.jpg" alt="Twisted Hate" class="img-fluid book-img">
                    </div>
                    <div class="book-info">
                        <h5 class="book-title">Twisted Hate</h5>
                        <p class="book-author">Ana Huang</p>
                        <p class="book-price">Rs.3340</p>
                        <button class="btn btn-sm btn-dark add-to-cart-btn w-100 mt-2">
                            <i class="fas fa-shopping-cart me-1"></i> Add to Cart
                        </button>
                    </div>
                </div>
            </div>
            <!-- Book 4 -->
            <div class="col-6 col-md-4 col-lg-3 mb-4">
                <div class="book-card" data-book-id="4">
                    <div class="book-img-container">
                        <img src="images/twisted-lies.jpg" alt="Twisted Lies" class="img-fluid book-img">
                    </div>
                    <div class="book-info">
                        <h5 class="book-title">Twisted Lies</h5>
                        <p class="book-author">Ana Huang</p>
                        <p class="book-price">Rs.3340</p>
                        <button class="btn btn-sm btn-dark add-to-cart-btn w-100 mt-2">
                            <i class="fas fa-shopping-cart me-1"></i> Add to Cart
                        </button>
                    </div>
                </div>
            </div>
            <!-- Book 5 -->
            <div class="col-6 col-md-4 col-lg-3 mb-4">
                <div class="book-card" data-book-id="5">
                    <div class="book-img-container">
                        <img src="images/dune.jpg" alt="Dune" class="img-fluid book-img">
                    </div>
                    <div class="book-info">
                        <h5 class="book-title">Dune</h5>
                        <p class="book-author">Frank Herbert</p>
                        <p class="book-price">Rs.5400</p>
                        <button class="btn btn-sm btn-dark add-to-cart-btn w-100 mt-2">
                            <i class="fas fa-shopping-cart me-1"></i> Add to Cart
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Newsletter Section -->
<section class="newsletter-section py-5 my-4">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-8 text-center">
                <h3 class="mb-3">Subscribe to Our Newsletter</h3>
                <p class="mb-4">Stay updated with our latest releases, promotions, and literary events.</p>
                <form class="newsletter-form" id="newsletterForm">
                    <div class="input-group mb-3">
                        <input type="email" class="form-control" placeholder="Your Email Address" aria-label="Email Address" id="newsletterEmail" required>
                        <button class="btn btn-dark" type="submit" id="newsletterSubmit">Subscribe</button>
                    </div>
                    <div class="form-check text-start">
                        <input class="form-check-input" type="checkbox" value="" id="privacyCheck" required>
                        <label class="form-check-label" for="privacyCheck">
                            I agree to the privacy policy
                        </label>
                    </div>
                </form>
                <div class="newsletter-success mt-3 d-none" id="newsletterSuccess">
                    <div class="alert alert-success">
                        Thank you for subscribing to our newsletter!
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Footer -->
<footer class="footer py-5">
    <div class="container">
        <div class="row">
            <div class="col-md-4 mb-4 mb-md-0">
                <h3 class="logo mb-4">Chapters & Beyond</h3>
                <p class="footer-text">
                    Discover a world of stories at Chapters & Beyond. From timeless classics to the latest bestsellers, we bring you a carefully curated selection of books across all genres. Whether you're a casual reader or a passionate bibliophile, our collection is designed to inspire and captivate.
                </p>
            </div>
            <div class="col-md-8">
                <div class="row">
                    <div class="col-md-4 mb-4 mb-md-0">
                        <h5 class="footer-heading">Categories</h5>
                        <ul class="footer-links">
                            <li><a href="fiction.html">Fiction</a></li>
                            <li><a href="non-fiction.html">Non-Fiction</a></li>
                            <li><a href="historic.html">Historic</a></li>
                            <li><a href="scientific.html">Scientific</a></li>
                        </ul>
                    </div>
                    <div class="col-md-4 mb-4 mb-md-0">
                        <h5 class="footer-heading">Quick Action</h5>
                        <ul class="footer-links">
                            <li><a href="index.html">Home</a></li>
                            <li><a href="about.html">About</a></li>
                            <li><a href="products.html">Products</a></li>
                        </ul>
                    </div>
                    <div class="col-md-4">
                        <h5 class="footer-heading">Contact Details</h5>
                        <ul class="footer-links">
                            <li>
                                <i class="fas fa-map-marker-alt me-2"></i>
                                SLIIT Malabe Campus, New Kandy Road, Malabe, Sri Lanka
                            </li>
                            <li>
                                <i class="fas fa-phone me-2"></i>
                                +11 754 4801 / +11 2413 901
                            </li>
                            <li>
                                <i class="fas fa-globe me-2"></i>
                                www.chaptersandbeyond.lk
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
        <div class="row mt-4">
            <div class="col-12">
                <p class="copyright text-center">Copyright © 2025 | Chapters & Beyond</p>
            </div>
        </div>
    </div>
</footer>

<!-- Cart Notification -->
<div class="toast-container position-fixed bottom-0 end-0 p-3">
    <div id="cartNotification" class="toast" role="alert" aria-live="assertive" aria-atomic="true">
        <div class="toast-header">
            <i class="fas fa-shopping-cart me-2"></i>
            <strong class="me-auto">Shopping Cart</strong>
            <button type="button" class="btn-close" data-bs-dismiss="toast" aria-label="Close"></button>
        </div>
        <div class="toast-body">
            Item added to your cart!
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<!-- Page Specific JS -->
<script src="assets/js/common.js"></script>
<script src="assets/js/index.js"></script>
<a href="hello-servlet">Hello Servlet</a>
</body>
</html>