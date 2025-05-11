<%@ page import="com.obms.onlinebookstoremanagementsystem.model.AdminUser" %>
<%
    AdminUser adminUser = (AdminUser) session.getAttribute("adminUser");
    if (adminUser == null) {
        // Forward server-side to another page
        RequestDispatcher rd = request.getRequestDispatcher("another_page.jsp");
        rd.forward(request, response);
        return; // stop further processing
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Profile | Chapters & Beyond</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Google Fonts - Poppins -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <!-- Common CSS -->
    <link rel="stylesheet" href="../../assets/css/common.css">
    <!-- Admin Common CSS -->
    <link rel="stylesheet" href="../../assets/css/admin-common.css">
    <!-- Page Specific CSS -->
    <link rel="stylesheet" href="../../assets/css/admin-profile.css">
</head>
<body>
    <!-- Header/Navigation -->
    <header class="py-3">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-3 mb-3 mb-md-0">
                    <a href="index.html" class="text-decoration-none">
                        <h1 class="logo m-0">Chapters & Beyond</h1>
                    </a>
                </div>
                <div class="col-md-5 mb-3 mb-md-0">
                    <div class="d-flex">
                        <div class="nav-links me-3 d-none d-md-flex">
                            <a href="index.html" class="me-3">Home</a>
                            <div class="dropdown d-inline-block">
                                <a href="#" class="dropdown-toggle" data-bs-toggle="dropdown">Categories</a>
                                <ul class="dropdown-menu">
                                    <li><a class="dropdown-item" href="fiction.html">Fiction</a></li>
                                    <li><a class="dropdown-item" href="non-fiction.html">Non-Fiction</a></li>
                                    <li><a class="dropdown-item" href="historic.html">Historic</a></li>
                                    <li><a class="dropdown-item" href="scientific.html">Scientific</a></li>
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
                            <a href="admin-profile.html" class="btn btn-outline-dark me-2 active">
                                <i class="fas fa-user-shield me-1"></i>
                            </a>
                            <a href="cart.html" class="btn btn-outline-dark position-relative">
                                <i class="fas fa-shopping-cart"></i>
                                <span class="cart-count" id="cartCount">0</span>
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
                        <li><a href="index.html">Home</a></li>
                        <li><a href="admin-profile.html">Admin Dashboard</a></li>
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

    <!-- Admin Profile Section -->
    <section class="admin-profile-section py-5">
        <div class="container">
            <div class="admin-profile-container">
                <!-- Sidebar -->
                <div class="admin-sidebar">
                    <div class="admin-profile-info text-center">
                        <div class="admin-avatar-container">
                            <img src="images/admin-avatar-placeholder.jpg" alt="Admin Avatar" class="admin-avatar" id="adminAvatar">
                        </div>
                        <h4 class="admin-name mt-3" id="adminName"><%= adminUser.getFirstName()%> <%= adminUser.getLastName()%></h4>
                    </div>
                    
                    <div class="admin-nav">
                        <a href="admin-profile.html" class="admin-nav-item">
                            <i class="fas fa-tachometer-alt me-2"></i> DASHBOARD
                        </a>
                        <a href="admin-book-list.html" class="admin-nav-item">
                            <i class="fas fa-boxes me-2"></i> INVENTORY
                        </a>
                        <a href="admin-list.html" class="admin-nav-item">
                            <i class="fas fa-users-cog me-2"></i> ADMIN MANAGEMENT
                        </a>
                        <a href="admin-logout.html" class="admin-nav-item">
                            <i class="fas fa-sign-out-alt me-2"></i> LOG - OUT
                        </a>
                    </div>
                </div>
                
                <!-- Main Content -->
                <div class="admin-content">
                    <h2 class="admin-content-title mb-4">ADMIN ACCOUNT</h2>
                    
                    <div class="admin-welcome mb-4">
                        <p class="welcome-text" id="welcomeMessage">Welcome to Chapters and Beyond, <%= adminUser.getFirstName()%> <%= adminUser.getLastName()%> !</p>
                        <p class="welcome-subtext">Manage your bookstore, update content, and keep the shelves stocked with stories. You're in control.</p>
                    </div>
                    
                    <form id="adminProfileForm" class="admin-profile-form">
                        <div class="row mb-4">
                            <div class="col-md-6 mb-3 mb-md-0">
                                <label for="firstName" class="form-label">First Name</label>
                                <input type="text" class="form-control" id="firstName" placeholder="First Name" value="<%= adminUser.getFirstName() %>">
                            </div>
                            <div class="col-md-6">
                                <label for="lastName" class="form-label">Last Name</label>
                                <input type="text" class="form-control" id="lastName" placeholder="Last Name" value="<%=adminUser.getLastName() %>">
                            </div>
                        </div>
                        
                        <div class="form-group mb-4">
                            <label for="employeeId" class="form-label">Employee ID</label>
                            <input type="text" class="form-control" id="employeeId" placeholder="Employee ID" value="<%= adminUser.getAdminID()%>" readonly>
                        </div>
                        
                        <div class="row mb-4">
                            <div class="col-md-6 mb-3 mb-md-0">
                                <label for="email" class="form-label">E-mail</label>
                                <input type="email" class="form-control" id="email" placeholder="Email" value="<%= adminUser.getEmail()%>">
                            </div>
                            <div class="col-md-6">
                                <label for="phone" class="form-label">Mobile Number</label>
                                <input type="tel" class="form-control" id="phone" placeholder="Mobile Number" value="<%= adminUser.getPhoneNumber() == null ? "":adminUser.getPhoneNumber() %>">
                            </div>
                        </div>
                        
                        <div class="text-end mt-4">
                            <button type="submit" class="btn btn-update">Update</button>
                        </div>
                    </form>
                    
                    <div class="form-message mt-3" id="profileMessage"></div>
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

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <!-- Common JS -->
    <script src="js/common.js"></script>
    <!-- Admin Common JS -->
    <script src="js/admin-common.js"></script>
    <!-- Page Specific JS -->
    <script src="js/admin-profile.js"></script>
</body>
</html>