<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer List - Admin Dashboard | Chapters & Beyond</title>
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
    <link rel="stylesheet" href="../../assets/css/admin-customer-list.css">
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
                        <li><a href="admin-dashboard.html">Admin Dashboard</a></li>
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
                    <a href="admin-customer-list.html" class="admin-nav-link active">Customers</a>
                    <a href="admin-list.html" class="admin-nav-link">Admins</a>
                    <a href="admin-orders.html" class="admin-nav-link">Orders</a>
                </div>
            </div>
        </div>
    </section>

    <!-- Customer List Section -->
    <section class="customer-list-section py-4">
        <div class="container">
            <div class="admin-content-header">
                <h3 class="admin-content-title">Customer List</h3>
                <div class="admin-content-actions">
                    <button class="btn btn-primary" id="addCustomerBtn">
                        <i class="fas fa-plus me-2"></i> Add New Customer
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
                        <select class="form-select" id="statusFilter">
                            <option value="">All Status</option>
                            <option value="active">Active</option>
                            <option value="inactive">Inactive</option>
                        </select>
                    </div>
                    <div class="col-md-3 mb-3 mb-md-0">
                        <select class="form-select" id="membershipFilter">
                            <option value="">All Membership</option>
                            <option value="standard">Standard</option>
                            <option value="premium">Premium</option>
                            <option value="vip">VIP</option>
                        </select>
                    </div>
                    <div class="col-md-3 mb-3 mb-md-0">
                        <select class="form-select" id="sortOptions">
                            <option value="name-asc">Name: A to Z</option>
                            <option value="name-desc">Name: Z to A</option>
                            <option value="date-asc">Join Date: Oldest First</option>
                            <option value="date-desc">Join Date: Newest First</option>
                            <option value="orders-asc">Orders: Low to High</option>
                            <option value="orders-desc">Orders: High to Low</option>
                        </select>
                    </div>
                    <div class="col-md-3">
                        <div class="input-group">
                            <input type="text" class="form-control" placeholder="Search customers..." id="customerSearch">
                            <button class="btn btn-outline-secondary" type="button" id="customerSearchBtn">
                                <i class="fas fa-search"></i>
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <div class="customer-grid" id="customerGrid">
                <!-- Row 1 -->
                <div class="row">
                    <!-- Customer 1 -->
                    <div class="col-md-3 col-sm-6 mb-4">
                        <div class="customer-card" data-id="1" data-status="active" data-membership="standard">
                            <div class="customer-img-container">
                                <img src="images/customer-profile.jpg" alt="Sergio Perez" class="customer-img">
                            </div>
                            <div class="customer-info">
                                <h5 class="customer-name">Sergio Perez</h5>
                                <p class="customer-email">sergioperez@gmail.com</p>
                                <p class="customer-phone">+94 70 524 87 67</p>
                                <div class="customer-actions">
                                    <button class="btn btn-sm btn-outline-danger remove-customer-btn">Remove</button>
                                    <button class="btn btn-sm btn-outline-primary view-customer-btn">View</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Customer 2 -->
                    <div class="col-md-3 col-sm-6 mb-4">
                        <div class="customer-card" data-id="2" data-status="active" data-membership="standard">
                            <div class="customer-img-container">
                                <img src="images/customer-profile.jpg" alt="Sergio Perez" class="customer-img">
                            </div>
                            <div class="customer-info">
                                <h5 class="customer-name">Sergio Perez</h5>
                                <p class="customer-email">sergioperez@gmail.com</p>
                                <p class="customer-phone">+94 70 524 87 67</p>
                                <div class="customer-actions">
                                    <button class="btn btn-sm btn-outline-danger remove-customer-btn">Remove</button>
                                    <button class="btn btn-sm btn-outline-primary view-customer-btn">View</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Customer 3 -->
                    <div class="col-md-3 col-sm-6 mb-4">
                        <div class="customer-card" data-id="3" data-status="active" data-membership="standard">
                            <div class="customer-img-container">
                                <img src="images/customer-profile.jpg" alt="Sergio Perez" class="customer-img">
                            </div>
                            <div class="customer-info">
                                <h5 class="customer-name">Sergio Perez</h5>
                                <p class="customer-email">sergioperez@gmail.com</p>
                                <p class="customer-phone">+94 70 524 87 67</p>
                                <div class="customer-actions">
                                    <button class="btn btn-sm btn-outline-danger remove-customer-btn">Remove</button>
                                    <button class="btn btn-sm btn-outline-primary view-customer-btn">View</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Customer 4 -->
                    <div class="col-md-3 col-sm-6 mb-4">
                        <div class="customer-card" data-id="4" data-status="active" data-membership="standard">
                            <div class="customer-img-container">
                                <img src="images/customer-profile.jpg" alt="Sergio Perez" class="customer-img">
                            </div>
                            <div class="customer-info">
                                <h5 class="customer-name">Sergio Perez</h5>
                                <p class="customer-email">sergioperez@gmail.com</p>
                                <p class="customer-phone">+94 70 524 87 67</p>
                                <div class="customer-actions">
                                    <button class="btn btn-sm btn-outline-danger remove-customer-btn">Remove</button>
                                    <button class="btn btn-sm btn-outline-primary view-customer-btn">View</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Row 2 -->
                <div class="row">
                    <!-- Customers 5-8 (same structure as above) -->
                    <!-- Customer 5 -->
                    <div class="col-md-3 col-sm-6 mb-4">
                        <div class="customer-card" data-id="5" data-status="active" data-membership="standard">
                            <div class="customer-img-container">
                                <img src="images/customer-profile.jpg" alt="Sergio Perez" class="customer-img">
                            </div>
                            <div class="customer-info">
                                <h5 class="customer-name">Sergio Perez</h5>
                                <p class="customer-email">sergioperez@gmail.com</p>
                                <p class="customer-phone">+94 70 524 87 67</p>
                                <div class="customer-actions">
                                    <button class="btn btn-sm btn-outline-danger remove-customer-btn">Remove</button>
                                    <button class="btn btn-sm btn-outline-primary view-customer-btn">View</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Customer 6 -->
                    <div class="col-md-3 col-sm-6 mb-4">
                        <div class="customer-card" data-id="6" data-status="active" data-membership="standard">
                            <div class="customer-img-container">
                                <img src="images/customer-profile.jpg" alt="Sergio Perez" class="customer-img">
                            </div>
                            <div class="customer-info">
                                <h5 class="customer-name">Sergio Perez</h5>
                                <p class="customer-email">sergioperez@gmail.com</p>
                                <p class="customer-phone">+94 70 524 87 67</p>
                                <div class="customer-actions">
                                    <button class="btn btn-sm btn-outline-danger remove-customer-btn">Remove</button>
                                    <button class="btn btn-sm btn-outline-primary view-customer-btn">View</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Customer 7 -->
                    <div class="col-md-3 col-sm-6 mb-4">
                        <div class="customer-card" data-id="7" data-status="active" data-membership="standard">
                            <div class="customer-img-container">
                                <img src="images/customer-profile.jpg" alt="Sergio Perez" class="customer-img">
                            </div>
                            <div class="customer-info">
                                <h5 class="customer-name">Sergio Perez</h5>
                                <p class="customer-email">sergioperez@gmail.com</p>
                                <p class="customer-phone">+94 70 524 87 67</p>
                                <div class="customer-actions">
                                    <button class="btn btn-sm btn-outline-danger remove-customer-btn">Remove</button>
                                    <button class="btn btn-sm btn-outline-primary view-customer-btn">View</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Customer 8 -->
                    <div class="col-md-3 col-sm-6 mb-4">
                        <div class="customer-card" data-id="8" data-status="active" data-membership="standard">
                            <div class="customer-img-container">
                                <img src="images/customer-profile.jpg" alt="Sergio Perez" class="customer-img">
                            </div>
                            <div class="customer-info">
                                <h5 class="customer-name">Sergio Perez</h5>
                                <p class="customer-email">sergioperez@gmail.com</p>
                                <p class="customer-phone">+94 70 524 87 67</p>
                                <div class="customer-actions">
                                    <button class="btn btn-sm btn-outline-danger remove-customer-btn">Remove</button>
                                    <button class="btn btn-sm btn-outline-primary view-customer-btn">View</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Additional rows would follow the same pattern -->
            </div>
            
            <!-- Pagination -->
            <nav aria-label="Customer list pagination" class="mt-4">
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

    <!-- Add/Edit Customer Modal -->
    <div class="modal fade" id="customerModal" tabindex="-1" aria-labelledby="customerModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="customerModalLabel">Add New Customer</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <form id="customerForm">
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="customerFirstName" class="form-label">First Name</label>
                                <input type="text" class="form-control" id="customerFirstName" required>
                            </div>
                            <div class="col-md-6">
                                <label for="customerLastName" class="form-label">Last Name</label>
                                <input type="text" class="form-control" id="customerLastName" required>
                            </div>
                        </div>
                        
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="customerEmail" class="form-label">Email</label>
                                <input type="email" class="form-control" id="customerEmail" required>
                            </div>
                            <div class="col-md-6">
                                <label for="customerPhone" class="form-label">Phone</label>
                                <input type="tel" class="form-control" id="customerPhone" required>
                            </div>
                        </div>
                        
                        <div class="row mb-3">
                            <div class="col-md-12">
                                <label for="customerAddress" class="form-label">Address</label>
                                <textarea class="form-control" id="customerAddress" rows="3"></textarea>
                            </div>
                        </div>
                        
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="customerMembership" class="form-label">Membership</label>
                                <select class="form-select" id="customerMembership">
                                    <option value="standard">Standard</option>
                                    <option value="premium">Premium</option>
                                    <option value="vip">VIP</option>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label for="customerStatus" class="form-label">Status</label>
                                <select class="form-select" id="customerStatus">
                                    <option value="active">Active</option>
                                    <option value="inactive">Inactive</option>
                                </select>
                            </div>
                        </div>
                        
                        <div class="mb-3">
                            <label for="customerPhoto" class="form-label">Profile Photo</label>
                            <input type="file" class="form-control" id="customerPhoto" accept="image/*">
                        </div>
                    </form>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn btn-primary" id="saveCustomerBtn">Save Customer</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Customer Details Modal -->
    <div class="modal fade" id="customerDetailsModal" tabindex="-1" aria-labelledby="customerDetailsModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="customerDetailsModalLabel">Customer Details</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="customer-details-container">
                        <div class="row">
                            <div class="col-md-4">
                                <div class="customer-details-img-container">
                                    <img src="images/customer-profile.jpg" alt="Customer" id="customerDetailsImg" class="img-fluid rounded">
                                </div>
                            </div>
                            <div class="col-md-8">
                                <h4 id="customerDetailsName">Sergio Perez</h4>
                                <p class="text-muted" id="customerDetailsMembership">Standard Member</p>
                                
                                <div class="customer-details-info">
                                    <div class="info-item">
                                        <i class="fas fa-envelope"></i>
                                        <span id="customerDetailsEmail">sergioperez@gmail.com</span>
                                    </div>
                                    <div class="info-item">
                                        <i class="fas fa-phone"></i>
                                        <span id="customerDetailsPhone">+94 70 524 87 67</span>
                                    </div>
                                    <div class="info-item">
                                        <i class="fas fa-map-marker-alt"></i>
                                        <span id="customerDetailsAddress">123 Main St, Colombo, Sri Lanka</span>
                                    </div>
                                    <div class="info-item">
                                        <i class="fas fa-calendar-alt"></i>
                                        <span id="customerDetailsJoinDate">Joined: January 15, 2023</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        
                        <div class="customer-details-stats mt-4">
                            <div class="row">
                                <div class="col-md-3 col-6">
                                    <div class="stats-item">
                                        <h5 id="customerDetailsOrders">12</h5>
                                        <p>Orders</p>
                                    </div>
                                </div>
                                <div class="col-md-3 col-6">
                                    <div class="stats-item">
                                        <h5 id="customerDetailsSpent">Rs. 45,600</h5>
                                        <p>Total Spent</p>
                                    </div>
                                </div>
                                <div class="col-md-3 col-6">
                                    <div class="stats-item">
                                        <h5 id="customerDetailsReviews">8</h5>
                                        <p>Reviews</p>
                                    </div>
                                </div>
                                <div class="col-md-3 col-6">
                                    <div class="stats-item">
                                        <h5 id="customerDetailsWishlist">5</h5>
                                        <p>Wishlist Items</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                        
                        <div class="customer-details-recent-orders mt-4">
                            <h5>Recent Orders</h5>
                            <div class="table-responsive">
                                <table class="table table-hover">
                                    <thead>
                                        <tr>
                                            <th>Order ID</th>
                                            <th>Date</th>
                                            <th>Items</th>
                                            <th>Total</th>
                                            <th>Status</th>
                                        </tr>
                                    </thead>
                                    <tbody id="customerDetailsOrdersTable">
                                        <tr>
                                            <td>ORD-123456</td>
                                            <td>2023-05-15</td>
                                            <td>3</td>
                                            <td>Rs. 9,800</td>
                                            <td><span class="badge bg-success">Delivered</span></td>
                                        </tr>
                                        <tr>
                                            <td>ORD-123457</td>
                                            <td>2023-04-22</td>
                                            <td>2</td>
                                            <td>Rs. 5,600</td>
                                            <td><span class="badge bg-success">Delivered</span></td>
                                        </tr>
                                        <tr>
                                            <td>ORD-123458</td>
                                            <td>2023-03-10</td>
                                            <td>1</td>
                                            <td>Rs. 3,200</td>
                                            <td><span class="badge bg-success">Delivered</span></td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-primary" id="editCustomerBtn">Edit Customer</button>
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
                    <p>Are you sure you want to delete this customer? This action cannot be undone.</p>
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
    <script src="js/admin-customer-list.js"></script>
</body>
</html>