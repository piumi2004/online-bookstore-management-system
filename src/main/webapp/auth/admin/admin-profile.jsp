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
                <a href="index.jsp" class="text-decoration-none">
                    <h1 class="logo m-0">Chapters & Beyond</h1>
                </a>
            </div>
            <div class="col-md-5 mb-3 mb-md-0">
                <div class="d-flex">
                    <div class="nav-links me-3 d-none d-md-flex">
                        <a href="index.jsp" class="me-3">Home</a>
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
                    <div class="auth-cart d-flex align-items-center">
                        <a href="admin-profile.jsp" class="btn btn-outline-dark me-2 active">
                            <i class="fas fa-user-shield me-1"></i>
                        </a>
                        <a href="cart.jsp" class="btn btn-outline-dark position-relative">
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
                    <li><a href="index.jsp">Home</a></li>
                    <li><a href="admin-profile.jsp">Admin Dashboard</a></li>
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
                        <img src="../../assets/images/default-admin-pic.jpg" alt="Admin Avatar" class="admin-avatar" id="adminAvatar">
                    </div>
                    <h4 class="admin-name mt-3" id="adminName"><%= adminUser.getFirstName()%> <%= adminUser.getLastName()%></h4>
                </div>

                <div class="admin-nav">
                    <a href="admin-profile.jsp" class="admin-nav-item">
                        <i class="fas fa-tachometer-alt me-2"></i> DASHBOARD
                    </a>
                    <a href="admin-book-list.jsp" class="admin-nav-item">
                        <i class="fas fa-boxes me-2"></i> INVENTORY
                    </a>
                    <a href="#" class="admin-nav-item" data-bs-toggle="modal" data-bs-target="#profileManagementModal">
                        <i class="fas fa-users-cog me-2"></i> PROFILE MANAGEMENT
                    </a>
                    <a href="#" class="admin-nav-item" data-bs-toggle="modal" data-bs-target="#logoutConfirmModal">
                        <i class="fas fa-sign-out-alt me-2"></i> LOG - OUT
                    </a>
                </div>
            </div>

            <!-- Main Content -->
            <div class="admin-content">
                <h2 class="admin-content-title">Profile Information</h2>

                <%
                    String error = request.getParameter("error");
                    String success = request.getParameter("success");
                    if (error != null && !error.isEmpty()) {
                %>
                <div class="alert alert-danger" role="alert">
                    <%= error %>
                </div>
                <%
                    }
                    if (success != null && !success.isEmpty()) {
                %>
                <div class="alert alert-success" role="alert">
                    <%= success %>
                </div>
                <%
                    }
                %>

                <form class="admin-profile-form" action="${pageContext.request.contextPath}/auth/admin/profile/update" method="post">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="firstName" class="form-label">First Name</label>
                            <input type="text" class="form-control" id="firstName" name="firstName" value="${adminUser.firstName}" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="lastName" class="form-label">Last Name</label>
                            <input type="text" class="form-control" id="lastName" name="lastName" value="${adminUser.lastName}" required>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label for="email" class="form-label">Email</label>
                        <input type="email" class="form-control" id="email" name="email" value="${adminUser.email}" required>
                    </div>
                    <div class="mb-3">
                        <label for="phone" class="form-label">Phone</label>
                        <input type="tel" class="form-control" id="phone" name="phone" value="${adminUser.phoneNumber}" required>
                    </div>
                    <div class="mb-3">
                        <label for="address" class="form-label">Address</label>
                        <textarea class="form-control" id="address" name="address" rows="3" required>${adminUser.address}</textarea>
                    </div>
                    <button type="submit" class="btn btn-update">Update</button>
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

<div class="modal fade" id="profileManagementModal" tabindex="-1" aria-labelledby="profileManagementModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="profileManagementModalLabel">Choose Management Type</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="d-grid gap-3">
                    <a href="admin-list.jsp" class="btn btn-primary btn-lg">
                        <i class="fas fa-user-shield me-2"></i>Admin Management
                    </a>
                    <a href="admin-customer-list.jsp" class="btn btn-success btn-lg">
                        <i class="fas fa-users me-2"></i>User Management
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<!-- Common JS -->
<script src="js/common.js"></script>
<!-- Admin Common JS -->
<script src="js/admin-common.js"></script>
<!-- Page Specific JS -->
<script src="js/admin-profile.js"></script>

<!-- Logout Confirmation Modal -->
<div class="modal fade" id="logoutConfirmModal" tabindex="-1" aria-labelledby="logoutConfirmModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="logoutConfirmModalLabel">Confirm Logout</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                Are you sure you want to logout?
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                <a href="admin-login.jsp" class="btn btn-primary">Confirm Logout</a>
            </div>
        </div>
    </div>
</div>
</body>
</html>

