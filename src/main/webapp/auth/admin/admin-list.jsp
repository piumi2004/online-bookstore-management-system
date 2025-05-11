<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin List - Admin Dashboard | Chapters & Beyond</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Google Fonts - Poppins -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <!-- Common CSS -->
    <link rel="stylesheet" href="../../assets/css/common.css">  rel="stylesheet">
    <!-- Common CSS -->
    <link rel="stylesheet" href="../../assets/css/common.css">
    <!-- Admin Common CSS -->
    <link rel="stylesheet" href="../../assets/css/admin-common.css">
    <!-- Page Specific CSS -->
    <link rel="stylesheet" href="../../assets/css/admin-list.css">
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
                            <a href="admin-dashboard.html" class="btn btn-outline-dark me-2 active">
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

    <!-- Admin Navigation -->
    <section class="admin-nav py-3">
        <div class="container">
            <div class="admin-nav-container">
                <h2 class="admin-nav-title">Admin Dashboard</h2>
                <div class="admin-nav-links">
                    <a href="admin-dashboard.html" class="admin-nav-link">Dashboard</a>
                    <a href="admin-book-list.html" class="admin-nav-link">Books</a>
                    <a href="admin-customer-list.html" class="admin-nav-link">Customers</a>
                    <a href="admin-list.html" class="admin-nav-link active">Admins</a>
                    <a href="admin-orders.html" class="admin-nav-link">Orders</a>
                </div>
            </div>
        </div>
    </section>

    <!-- Admin List Section -->
    <section class="admin-list-section py-4">
        <div class="container">
            <div class="admin-content-header">
                <h3 class="admin-content-title">Admin Staff List</h3>
                <div class="admin-content-actions">
                    <button class="btn btn-primary" id="addAdminBtn">
                        <i class="fas fa-plus me-2"></i> Add New Admin
                    </button>
                    <div class="dropdown ms-2">
                        <button class="btn btn-outline-secondary dropdown-toggle" type="button" id="exportDropdown" data-bs-toggle="dropdown" aria-expanded="false">
                            <i class="fas fa-download me-2"></i> Export
                        </button>
                        <ul class="dropdown-menu" aria-labelledby="exportDropdown">
                            <li><a class="dropdown-item" href="#" id="exportCSV">CSV</a></li>
                            <li><a class="dropdown-item" href="#" id="exportPDF">PDF</a></li>
                            <li><a class="dropdown-item" href="#" id="exportExcel">Excel</a></li>
                        </ul>
                    </div>
                </div>
            </div>

            <div class="admin-filters mb-4">
                <div class="row">
                    <div class="col-md-3 mb-3 mb-md-0">
                        <select class="form-select" id="roleFilter">
                            <option value="">All Roles</option>
                            <option value="inventory-manager">Inventory Manager</option>
                            <option value="sales-manager">Sales Manager</option>
                            <option value="customer-service">Customer Service</option>
                            <option value="admin">Admin</option>
                        </select>
                    </div>
                    <div class="col-md-3 mb-3 mb-md-0">
                        <select class="form-select" id="statusFilter">
                            <option value="">All Status</option>
                            <option value="active">Active</option>
                            <option value="inactive">Inactive</option>
                        </select>
                    </div>
                    <div class="col-md-3 mb-3 mb-md-0">
                        <select class="form-select" id="sortOptions">
                            <option value="name-asc">Name: A to Z</option>
                            <option value="name-desc">Name: Z to A</option>
                            <option value="role-asc">Role: A to Z</option>
                            <option value="role-desc">Role: Z to A</option>
                            <option value="id-asc">ID: Low to High</option>
                            <option value="id-desc">ID: High to Low</option>
                        </select>
                    </div>
                    <div class="col-md-3">
                        <div class="input-group">
                            <input type="text" class="form-control" placeholder="Search admins..." id="adminSearch">
                            <button class="btn btn-outline-secondary" type="button" id="adminSearchBtn">
                                <i class="fas fa-search"></i>
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <div class="admin-grid" id="adminGrid">
                <!-- Row 1 -->
                <div class="row">
                    <!-- Admin 1 -->
                    <div class="col-md-3 col-sm-6 mb-4">
                        <div class="admin-card" data-id="1" data-role="inventory-manager" data-status="active">
                            <div class="admin-img-container">
                                <img src="images/admin-profile.jpg" alt="Hugh Jackman" class="admin-img">
                            </div>
                            <div class="admin-info">
                                <h5 class="admin-name">Hugh Jackman</h5>
                                <p class="admin-role">Inventory Manager</p>
                                <p class="admin-employee-id">Employee ID: 1001</p>
                                <p class="admin-email">hughjackman@gmail.com</p>
                                <p class="admin-phone">+94 70 526 24 97</p>
                                <div class="admin-actions">
                                    <button class="btn btn-sm btn-outline-danger remove-admin-btn">Remove</button>
                                    <button class="btn btn-sm btn-outline-primary edit-admin-btn">Edit</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Admin 2 -->
                    <div class="col-md-3 col-sm-6 mb-4">
                        <div class="admin-card" data-id="2" data-role="inventory-manager" data-status="active">
                            <div class="admin-img-container">
                                <img src="images/admin-profile.jpg" alt="Hugh Jackman" class="admin-img">
                            </div>
                            <div class="admin-info">
                                <h5 class="admin-name">Hugh Jackman</h5>
                                <p class="admin-role">Inventory Manager</p>
                                <p class="admin-employee-id">Employee ID: 1001</p>
                                <p class="admin-email">hughjackman@gmail.com</p>
                                <p class="admin-phone">+94 70 526 24 97</p>
                                <div class="admin-actions">
                                    <button class="btn btn-sm btn-outline-danger remove-admin-btn">Remove</button>
                                    <button class="btn btn-sm btn-outline-primary edit-admin-btn">Edit</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Admin 3 -->
                    <div class="col-md-3 col-sm-6 mb-4">
                        <div class="admin-card" data-id="3" data-role="inventory-manager" data-status="active">
                            <div class="admin-img-container">
                                <img src="images/admin-profile.jpg" alt="Hugh Jackman" class="admin-img">
                            </div>
                            <div class="admin-info">
                                <h5 class="admin-name">Hugh Jackman</h5>
                                <p class="admin-role">Inventory Manager</p>
                                <p class="admin-employee-id">Employee ID: 1001</p>
                                <p class="admin-email">hughjackman@gmail.com</p>
                                <p class="admin-phone">+94 70 526 24 97</p>
                                <div class="admin-actions">
                                    <button class="btn btn-sm btn-outline-danger remove-admin-btn">Remove</button>
                                    <button class="btn btn-sm btn-outline-primary edit-admin-btn">Edit</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Admin 4 -->
                    <div class="col-md-3 col-sm-6 mb-4">
                        <div class="admin-card" data-id="4" data-role="inventory-manager" data-status="active">
                            <div class="admin-img-container">
                                <img src="images/admin-profile.jpg" alt="Hugh Jackman" class="admin-img">
                            </div>
                            <div class="admin-info">
                                <h5 class="admin-name">Hugh Jackman</h5>
                                <p class="admin-role">Inventory Manager</p>
                                <p class="admin-employee-id">Employee ID: 1001</p>
                                <p class="admin-email">hughjackman@gmail.com</p>
                                <p class="admin-phone">+94 70 526 24 97</p>
                                <div class="admin-actions">
                                    <button class="btn btn-sm btn-outline-danger remove-admin-btn">Remove</button>
                                    <button class="btn btn-sm btn-outline-primary edit-admin-btn">Edit</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Row 2 -->
                <div class="row">
                    <!-- Admins 5-8 (same structure as above) -->
                    <!-- Admin 5 -->
                    <div class="col-md-3 col-sm-6 mb-4">
                        <div class="admin-card" data-id="5" data-role="inventory-manager" data-status="active">
                            <div class="admin-img-container">
                                <img src="images/admin-profile.jpg" alt="Hugh Jackman" class="admin-img">
                            </div>
                            <div class="admin-info">
                                <h5 class="admin-name">Hugh Jackman</h5>
                                <p class="admin-role">Inventory Manager</p>
                                <p class="admin-employee-id">Employee ID: 1001</p>
                                <p class="admin-email">hughjackman@gmail.com</p>
                                <p class="admin-phone">+94 70 526 24 97</p>
                                <div class="admin-actions">
                                    <button class="btn btn-sm btn-outline-danger remove-admin-btn">Remove</button>
                                    <button class="btn btn-sm btn-outline-primary edit-admin-btn">Edit</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Admin 6 -->
                    <div class="col-md-3 col-sm-6 mb-4">
                        <div class="admin-card" data-id="6" data-role="inventory-manager" data-status="active">
                            <div class="admin-img-container">
                                <img src="images/admin-profile.jpg" alt="Hugh Jackman" class="admin-img">
                            </div>
                            <div class="admin-info">
                                <h5 class="admin-name">Hugh Jackman</h5>
                                <p class="admin-role">Inventory Manager</p>
                                <p class="admin-employee-id">Employee ID: 1001</p>
                                <p class="admin-email">hughjackman@gmail.com</p>
                                <p class="admin-phone">+94 70 526 24 97</p>
                                <div class="admin-actions">
                                    <button class="btn btn-sm btn-outline-danger remove-admin-btn">Remove</button>
                                    <button class="btn btn-sm btn-outline-primary edit-admin-btn">Edit</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Admin 7 -->
                    <div class="col-md-3 col-sm-6 mb-4">
                        <div class="admin-card" data-id="7" data-role="inventory-manager" data-status="active">
                            <div class="admin-img-container">
                                <img src="images/admin-profile.jpg" alt="Hugh Jackman" class="admin-img">
                            </div>
                            <div class="admin-info">
                                <h5 class="admin-name">Hugh Jackman</h5>
                                <p class="admin-role">Inventory Manager</p>
                                <p class="admin-employee-id">Employee ID: 1001</p>
                                <p class="admin-email">hughjackman@gmail.com</p>
                                <p class="admin-phone">+94 70 526 24 97</p>
                                <div class="admin-actions">
                                    <button class="btn btn-sm btn-outline-danger remove-admin-btn">Remove</button>
                                    <button class="btn btn-sm btn-outline-primary edit-admin-btn">Edit</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Admin 8 -->
                    <div class="col-md-3 col-sm-6 mb-4">
                        <div class="admin-card" data-id="8" data-role="inventory-manager" data-status="active">
                            <div class="admin-img-container">
                                <img src="images/admin-profile.jpg" alt="Hugh Jackman" class="admin-img">
                            </div>
                            <div class="admin-info">
                                <h5 class="admin-name">Hugh Jackman</h5>
                                <p class="admin-role">Inventory Manager</p>
                                <p class="admin-employee-id">Employee ID: 1001</p>
                                <p class="admin-email">hughjackman@gmail.com</p>
                                <p class="admin-phone">+94 70 526 24 97</p>
                                <div class="admin-actions">
                                    <button class="btn btn-sm btn-outline-danger remove-admin-btn">Remove</button>
                                    <button class="btn btn-sm btn-outline-primary edit-admin-btn">Edit</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Additional rows would follow the same pattern -->
            </div>
            
            <!-- Pagination -->
            <nav aria-label="Admin list pagination" class="mt-4">
                <ul class="pagination justify-content-center">
                    <li class="page-item disabled">
                        <a class="page-link" href="#" tabindex="-1" aria-disabled="true">
                            <i class="fas fa-chevron-left"></i>
                        </a>
                    </li>
                    <li class="page-item active"><a class="page-link" href="#">1</a></li>
                    <li class="page-item"><a class="page-link" href="#">2</a></li>
                    <li class="page-item"><a class="page-link" href="#">3</a></li>
                    <li class="page-item">
                        <a class="page-link" href="#">
                            <i class="fas fa-chevron-right"></i>
                        </a>
                    </li>
                </ul>
            </nav>
        </div>
    </section>

    <!-- Add/Edit Admin Modal -->
    <div class="modal fade" id="adminModal" tabindex="-1" aria-labelledby="adminModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="adminModalLabel">Add New Admin</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <form id="adminForm">
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="adminFirstName" class="form-label">First Name</label>
                                <input type="text" class="form-control" id="adminFirstName" required>
                            </div>
                            <div class="col-md-6">
                                <label for="adminLastName" class="form-label">Last Name</label>
                                <input type="text" class="form-control" id="adminLastName" required>
                            </div>
                        </div>
                        
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="adminEmail" class="form-label">Email</label>
                                <input type="email" class="form-control" id="adminEmail" required>
                            </div>
                            <div class="col-md-6">
                                <label for="adminPhone" class="form-label">Phone</label>
                                <input type="tel" class="form-control" id="adminPhone" required>
                            </div>
                        </div>
                        
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="adminRole" class="form-label">Role</label>
                                <select class="form-select" id="adminRole" required>
                                    <option value="">Select Role</option>
                                    <option value="inventory-manager">Inventory Manager</option>
                                    <option value="sales-manager">Sales Manager</option>
                                    <option value="customer-service">Customer Service</option>
                                    <option value="admin">Admin</option>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label for="adminEmployeeId" class="form-label">Employee ID</label>
                                <input type="text" class="form-control" id="adminEmployeeId" required>
                            </div>
                        </div>
                        
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="adminPassword" class="form-label">Password</label>
                                <input type="password" class="form-control" id="adminPassword" required>
                            </div>
                            <div class="col-md-6">
                                <label for="adminConfirmPassword" class="form-label">Confirm Password</label>
                                <input type="password" class="form-control" id="adminConfirmPassword" required>
                            </div>
                        </div>
                        
                        <div class="mb-3">
                            <label for="adminPhoto" class="form-label">Profile Photo</label>
                            <input type="file" class="form-control" id="adminPhoto" accept="image/*">
                        </div>
                        
                        <div class="mb-3">
                            <div class="form-check">
                                <input class="form-check-input" type="checkbox" id="adminStatus" checked>
                                <label class="form-check-label" for="adminStatus">
                                    Active
                                </label>
                            </div>
                        </div>
                    </form>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn btn-primary" id="saveAdminBtn">Save Admin</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div class="modal fade" id="deleteModal" tabindex="-1" aria-labelledby="deleteModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="deleteModalLabel">Confirm Delete</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p>Are you sure you want to delete this admin? This action cannot be undone.</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn btn-danger" id="confirmDeleteBtn">Delete</button>
                </div>
            </div>
        </div>
    </div>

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
    <script src="js/admin-list.js"></script>
</body>
</html>