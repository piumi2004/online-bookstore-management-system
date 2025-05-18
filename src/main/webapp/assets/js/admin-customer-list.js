// Admin Customer List Page JavaScript

// Declare variables (assuming they are defined elsewhere or will be)
let initializeCustomerDataFunc;
let openCustomerModalFunc;
let saveCustomerFunc;
let openCustomerDetailsModalFunc;
let bootstrap;
let openDeleteModalFunc; // Declare openDeleteModal

document.addEventListener('DOMContentLoaded', function() {
    // Initialize customer data
    initializeCustomerDataFunc();
    
    // Add Customer button
    const addCustomerBtn = document.getElementById('addCustomerBtn');
    if (addCustomerBtn) {
        addCustomerBtn.addEventListener('click', function() {
            openCustomerModalFunc();
        });
    }
    
    // Save Customer button
    const saveCustomerBtn = document.getElementById('saveCustomerBtn');
    if (saveCustomerBtn) {
        saveCustomerBtn.addEventListener('click', function() {
            saveCustomerFunc();
        });
    }
    
    // View Customer buttons
    const viewButtons = document.querySelectorAll('.view-customer-btn');
    viewButtons.forEach(button => {
        button.addEventListener('click', function() {
            const customerId = this.closest('.customer-card').getAttribute('data-id');
            openCustomerDetailsModalFunc(customerId);
        });
    });
    
    // Edit Customer button in details modal
    const editCustomerBtn = document.getElementById('editCustomerBtn');
    if (editCustomerBtn) {
        editCustomerBtn.addEventListener('click', function() {
            const customerId = this.getAttribute('data-id');
            
            // Close details modal
            const detailsModal = bootstrap.Modal.getInstance(document.getElementById('customerDetailsModal'));
            detailsModal.hide();
            
            // Open edit modal
            setTimeout(() => {
                openCustomerModalFunc(customerId);
            }, 500);
        });
    }
    
    // Remove Customer buttons
    const removeButtons = document.querySelectorAll('.remove-customer-btn');
    removeButtons.forEach(button => {
        button.addEventListener('click', function() {
            const customerId = this.closest('.customer-card').getAttribute('data-id');
            openDeleteModalFunc(customerId, 'customer');
        });
    });
    
    // Confirm Delete button
    const confirmDeleteBtn = document.getElementById('confirmDeleteBtn');
    if (confirmDeleteBtn) {
        confirmDeleteBtn.addEventListener('click', function() {
            const itemId = this.getAttribute('data-id');
            const itemType = this.getAttribute('data-type');
            
            if (itemType === 'customer') {
                deleteCustomer(itemId);
            }
            
            // Close modal
            const deleteModal = bootstrap.Modal.getInstance(document.getElementById('deleteModal'));
            deleteModal.hide();
        });
    }
    
    // Customer photo image preview
    const customerPhotoInput = document.getElementById('customerPhoto');
    if (customerPhotoInput) {
        customerPhotoInput.addEventListener('change', function() {
            const file = this.files[0];
            if (file) {
                const reader = new FileReader();
                const preview = document.createElement('img');
                preview.className = 'customer-form-img-preview';
                preview.id = 'customerPhotoPreview';
                
                // Remove existing preview if any
                const existingPreview = document.getElementById('customerPhotoPreview');
                if (existingPreview) {
                    existingPreview.remove();
                }
                
                reader.onload = function(e) {
                    preview.src = e.target.result;
                    preview.style.display = 'block';
                    customerPhotoInput.parentNode.appendChild(preview);
                };
                
                reader.readAsDataURL(file);
            }
        });
    }
    
    // Search functionality
    const searchInput = document.getElementById('customerSearch');
    const searchBtn = document.getElementById('customerSearchBtn');
    
    if (searchBtn && searchInput) {
        searchBtn.addEventListener('click', function() {
            searchCustomers(searchInput.value);
        });
        
        searchInput.addEventListener('keyup', function(e) {
            if (e.key === 'Enter') {
                searchCustomers(this.value);
            }
        });
    }
    
    // Filter and sort functionality
    const statusFilter = document.getElementById('statusFilter');
    const membershipFilter = document.getElementById('membershipFilter');
    const sortOptions = document.getElementById('sortOptions');
    
    if (statusFilter && membershipFilter && sortOptions) {
        statusFilter.addEventListener('change', applyFilters);
        membershipFilter.addEventListener('change', applyFilters);
        sortOptions.addEventListener('change', applyFilters);
    }
    
    // Pagination
    const paginationLinks = document.querySelectorAll('.pagination .page-link');
    paginationLinks.forEach(link => {
        link.addEventListener('click', function(e) {
            e.preventDefault();
            
            // Remove active class from all page items
            document.querySelectorAll('.pagination .page-item').forEach(item => {
                item.classList.remove('active');
            });
            
            // Add active class to clicked page item
            if (!this.parentElement.classList.contains('disabled')) {
                this.parentElement.classList.add('active');
            }
            
            // In a real application, you would load the appropriate page of customers here
            // For this demo, we'll just scroll to the top of the customers section
            document.getElementById('customerGrid').scrollIntoView({ behavior: 'smooth' });
        });
    });
});

// Initialize customer data
function initializeCustomerDataFunc() {
    // In a real application, this would fetch data from a server
    // For this demo, we'll use localStorage to simulate a database
    
    // Check if we already have customer data in localStorage
    if (!localStorage.getItem('customerData')) {
        // Create sample customer data
        const sampleCustomers = [
            {
                id: 1,
                firstName: 'Sergio',
                lastName: 'Perez',
                email: 'sergioperez@gmail.com',
                phone: '+94 70 524 87 67',
                address: '123 Main St, Colombo, Sri Lanka',
                membership: 'standard',
                status: 'active',
                joinDate: '2023-01-15',
                orders: 12,
                totalSpent: 45600,
                reviews: 8,
                wishlist: 5,
                image: 'images/customer-profile.jpg',
                recentOrders: [
                    {
                        id: 'ORD-123456',
                        date: '2023-05-15',
                        items: 3,
                        total: 9800,
                        status: 'delivered'
                    },
                    {
                        id: 'ORD-123457',
                        date: '2023-04-22',
                        items: 2,
                        total: 5600,
                        status: 'delivered'
                    },
                    {
                        id: 'ORD-123458',
                        date: '2023-03-10',
                        items: 1,
                        total: 3200,
                        status: 'delivered'
                    }
                ]
            },
            // More sample customers would be added here
        ];
        
        // Save to localStorage
        localStorage.setItem('customerData', JSON.stringify(sampleCustomers));
    }
}

// Open customer modal for add/edit
function openCustomerModalFunc(customerId = null) {
    const modal = new bootstrap.Modal(document.getElementById('customerModal'));
    const modalTitle = document.getElementById('customerModalLabel');
    const customerForm = document.getElementById('customerForm');
    
    // Clear previous form data
    customerForm.reset();
    
    // Remove existing preview if any
    const existingPreview = document.getElementById('customerPhotoPreview');
    if (existingPreview) {
        existingPreview.remove();
    }
    
    if (customerId) {
        // Edit mode
        modalTitle.textContent = 'Edit Customer';
        
        // Get customer data
        const customers = JSON.parse(localStorage.getItem('customerData')) || [];
        const customer = customers.find(c => c.id == customerId);
        
        if (customer) {
            // Fill form with customer data
            document.getElementById('customerFirstName').value = customer.firstName;
            document.getElementById('customerLastName').value = customer.lastName;
            document.getElementById('customerEmail').value = customer.email;
            document.getElementById('customerPhone').value = customer.phone;
            document.getElementById('customerAddress').value = customer.address || '';
            document.getElementById('customerMembership').value = customer.membership;
            document.getElementById('customerStatus').value = customer.status;
            
            // Create image preview if available
            if (customer.image) {
                const preview = document.createElement('img');
                preview.src = customer.image;
                preview.className = 'customer-form-img-preview';
                preview.id = 'customerPhotoPreview';
                preview.style.display = 'block';
                
                const customerPhotoInput = document.getElementById('customerPhoto');
                if (customerPhotoInput) {
                    customerPhotoInput.parentNode.appendChild(preview);
                }
            }
            
            // Set data-id attribute for the save button
            document.getElementById('saveCustomerBtn').setAttribute('data-id', customerId);
        }
    } else {
        // Add mode
        modalTitle.textContent = 'Add New Customer';
        document.getElementById('saveCustomerBtn').removeAttribute('data-id');
    }
    
    modal.show();
}

// Open customer details modal
function openCustomerDetailsModalFunc(customerId) {
    const modal = new bootstrap.Modal(document.getElementById('customerDetailsModal'));
    
    // Get customer data
    const customers = JSON.parse(localStorage.getItem('customerData')) || [];
    const customer = customers.find(c => c.id == customerId);
    
    if (customer) {
        // Fill modal with customer data
        document.getElementById('customerDetailsName').textContent = `${customer.firstName} ${customer.lastName}`;
        document.getElementById('customerDetailsMembership').textContent = `${customer.membership.charAt(0).toUpperCase() + customer.membership.slice(1)} Member`;
        document.getElementById('customerDetailsEmail').textContent = customer.email;
        document.getElementById('customerDetailsPhone').textContent = customer.phone;
        document.getElementById('customerDetailsAddress').textContent = customer.address || 'No address provided';
        
        // Format join date
        const joinDate = new Date(customer.joinDate);
        const formattedJoinDate = joinDate.toLocaleDateString('en-US', { year: 'numeric', month: 'long', day: 'numeric' });
        document.getElementById('customerDetailsJoinDate').textContent = `Joined: ${formattedJoinDate}`;
        
        // Set customer stats
        document.getElementById('customerDetailsOrders').textContent = customer.orders || 0;
        document.getElementById('customerDetailsSpent').textContent = `Rs. ${(customer.totalSpent || 0).toLocaleString()}`;
        document.getElementById('customerDetailsReviews').textContent = customer.reviews || 0;
        document.getElementById('customerDetailsWishlist').textContent = customer.wishlist || 0;
        
        // Set customer image
        if (customer.image) {
            document.getElementById('customerDetailsImg').src = customer.image;
        }
        
        // Set recent orders
        const ordersTable = document.getElementById('customerDetailsOrdersTable');
        ordersTable.innerHTML = '';
        
        if (customer.recentOrders && customer.recentOrders.length > 0) {
            customer.recentOrders.forEach(order => {
                const row = document.createElement('tr');
                
                row.innerHTML = `
                    <td>${order.id}</td>
                    <td>${order.date}</td>
                    <td>${order.items}</td>
                    <td>Rs. ${order.total.toLocaleString()}</td>
                    <td><span class="badge bg-${getStatusColor(order.status)}">${order.status.charAt(0).toUpperCase() + order.status.slice(1)}</span></td>
                `;
                
                ordersTable.appendChild(row);
            });
        } else {
            const row = document.createElement('tr');
            row.innerHTML = `<td colspan="5" class="text-center">No orders found</td>`;
            ordersTable.appendChild(row);
        }
        
        // Set data-id attribute for the edit button
        document.getElementById('editCustomerBtn').setAttribute('data-id', customerId);
    }
    
    modal.show();
}

// Get status color for badges
function getStatusColor(status) {
    switch (status.toLowerCase()) {
        case 'delivered':
            return 'success';
        case 'processing':
            return 'primary';
        case 'shipped':
            return 'info';
        case 'pending':
            return 'warning';
        case 'cancelled':
            return 'danger';
        default:
            return 'secondary';
    }
}

// Save customer data
function saveCustomerFunc() {
    const customerForm = document.getElementById('customerForm');
    
    // Basic form validation
    if (!customerForm.checkValidity()) {
        customerForm.reportValidity();
        return;
    }
    
    // Get form data
    const customerId = document.getElementById('saveCustomerBtn').getAttribute('data-id');
    const firstName = document.getElementById('customerFirstName').value;
    const lastName = document.getElementById('customerLastName').value;
    const email = document.getElementById('customerEmail').value;
    const phone = document.getElementById('customerPhone').value;
    const address = document.getElementById('customerAddress').value;
    const membership = document.getElementById('customerMembership').value;
    const status = document.getElementById('customerStatus').value;
    
    // Get image if available
    let image = 'images/customer-profile.jpg'; // Default image
    const preview = document.getElementById('customerPhotoPreview');
    if (preview) {
        image = preview.src;
    }
    
    // Get existing customers
    let customers = JSON.parse(localStorage.getItem('customerData')) || [];
    
    if (customerId) {
        // Update existing customer
        const index = customers.findIndex(c => c.id == customerId);
        if (index !== -1) {
            customers[index] = {
                ...customers[index],
                firstName,
                lastName,
                email,
                phone,
                address,
                membership,
                status,
                image
            };
            
            showNotification('Customer updated successfully!', 'success');
        }
    } else {
        // Add new customer
        const newId = customers.length > 0 ? Math.max(...customers.map(c => c.id)) + 1 : 1;
        const today = new Date().toISOString().split('T')[0]; // Format: YYYY-MM-DD
        
        customers.push({
            id: newId,
            firstName,
            lastName,
            email,
            phone,
            address,
            membership,
            status,
            image,
            joinDate: today,
            orders: 0,
            totalSpent: 0,
            reviews: 0,
            wishlist: 0,
            recentOrders: []
        });
        
        showNotification('Customer added successfully!', 'success');
    }
    
    // Save updated customers to localStorage
    localStorage.setItem('customerData', JSON.stringify(customers));
    
    // Close modal
    const modal = bootstrap.Modal.getInstance(document.getElementById('customerModal'));
    modal.hide();
    
    // In a real application, you would refresh the customer list here
    // For this demo, we'll just reload the page
    setTimeout(() => {
        window.location.reload();
    }, 1500);
}

// Open delete confirmation modal
function openDeleteModalFunc(itemId, itemType) {
    const deleteModal = new bootstrap.Modal(document.getElementById('deleteModal'));
    const confirmBtn = document.getElementById('confirmDeleteBtn');
    
    confirmBtn.setAttribute('data-id', itemId);
    confirmBtn.setAttribute('data-type', itemType);
    
    deleteModal.show();
}

// Delete customer
function deleteCustomer(customerId) {
    // Get existing customers
    let customers = JSON.parse(localStorage.getItem('customerData')) || [];
    
    // Remove customer with matching ID
    customers = customers.filter(customer => customer.id != customerId);
    
    // Save updated customers to localStorage
    localStorage.setItem('customerData', JSON.stringify(customers));
    
    // Show success notification
    showNotification('Customer deleted successfully!', 'success');
    
    // In a real application, you would refresh the customer list here
    // For this demo, we'll just reload the page
    setTimeout(() => {
        window.location.reload();
    }, 1500);
}

// Search customers
function searchCustomers(query) {
    if (!query) {
        // If search query is empty, reset filters
        resetFilters();
        return;
    }
    
    query = query.toLowerCase().trim();
    
    const customerCards = document.querySelectorAll('.customer-card');
    let visibleCount = 0;
    
    customerCards.forEach(card => {
        const name = card.querySelector('.customer-name').textContent.toLowerCase();
        const email = card.querySelector('.customer-email').textContent.toLowerCase();
        const phone = card.querySelector('.customer-phone').textContent.toLowerCase();
        
        if (name.includes(query) || email.includes(query) || phone.includes(query)) {
            card.closest('.col-md-3').style.display = '';
            visibleCount++;
        } else {
            card.closest('.col-md-3').style.display = 'none';
        }
    });
    
    // Update results count if needed
    
    // Show notification if no results
    if (visibleCount === 0) {
        showNotification('No customers found matching your search.', 'error');
    }
}

// Apply filters
function applyFilters() {
    const statusFilter = document.getElementById('statusFilter').value;
    const membershipFilter = document.getElementById('membershipFilter').value;
    const sortOption = document.getElementById('sortOptions').value;
    
    const customerCards = document.querySelectorAll('.customer-card');
    let visibleCount = 0;
    
    // First, filter the customers
    customerCards.forEach(card => {
        const status = card.getAttribute('data-status') || '';
        const membership = card.getAttribute('data-membership') || '';
        
        let showCard = true;
        
        // Apply status filter
        if (statusFilter && status !== statusFilter) {
            showCard = false;
        }
        
        // Apply membership filter
        if (membershipFilter && membership !== membershipFilter) {
            showCard = false;
        }
        
        if (showCard) {
            card.closest('.col-md-3').style.display = '';
            visibleCount++;
        } else {
            card.closest('.col-md-3').style.display = 'none';
        }
    });
    
    // Then, sort the visible customers
    if (sortOption) {
        sortCustomers(sortOption);
    }
}

// Sort customers
function sortCustomers(sortOption) {
    const customerGrid = document.getElementById('customerGrid');
    const rows = Array.from(customerGrid.querySelectorAll('.row'));
    
    rows.forEach(row => {
        const cards = Array.from(row.querySelectorAll('.col-md-3')).filter(card => card.style.display !== 'none');
        
        cards.sort((a, b) => {
            const cardA = a.querySelector('.customer-card');
            const cardB = b.querySelector('.customer-card');
            
            if (sortOption === 'name-asc') {
                const nameA = cardA.querySelector('.customer-name').textContent;
                const nameB = cardB.querySelector('.customer-name').textContent;
                return nameA.localeCompare(nameB);
            } else if (sortOption === 'name-desc') {
                const nameA = cardA.querySelector('.customer-name').textContent;
                const nameB = cardB.querySelector('.customer-name').textContent;
                return nameB.localeCompare(nameA);
            } else if (sortOption === 'date-asc' || sortOption === 'date-desc') {
                // In a real application, you would sort by join date
                // For this demo, we'll just use the customer ID as a proxy for join date
                const idA = parseInt(cardA.getAttribute('data-id'));
                const idB = parseInt(cardB.getAttribute('data-id'));
                return sortOption === 'date-asc' ? idA - idB : idB - idA;
            } else if (sortOption === 'orders-asc' || sortOption === 'orders-desc') {
                // In a real application, you would sort by order count
                // For this demo, we'll just use random values
                const ordersA = Math.floor(Math.random() * 20);
                const ordersB = Math.floor(Math.random() * 20);
                return sortOption === 'orders-asc' ? ordersA - ordersB : ordersB - ordersA;
            }
            
            return 0;
        });
        
        // Reorder cards in the row
        cards.forEach(card => {
            row.appendChild(card);
        });
    });
}

// Reset filters
function resetFilters() {
    const statusFilter = document.getElementById('statusFilter');
    const membershipFilter = document.getElementById('membershipFilter');
    const sortOptions = document.getElementById('sortOptions');
    const searchInput = document.getElementById('customerSearch');
    
    if (statusFilter) statusFilter.value = '';
    if (membershipFilter) membershipFilter.value = '';
    if (sortOptions) sortOptions.value = 'name-asc';
    if (searchInput) searchInput.value = '';
    
    // Show all customers
    const customerCards = document.querySelectorAll('.col-md-3');
    customerCards.forEach(card => {
        card.style.display = '';
    });
}

// Show notification
function showNotification(message, type = 'success') {
    // Create notification element
    const notification = document.createElement('div');
    notification.className = `notification ${type}`;
    notification.innerHTML = `
        <div class="notification-content">
            <i class="fas ${type === 'success' ? 'fa-check-circle' : 'fa-exclamation-circle'} me-2"></i>
            <span>${message}</span>
        </div>
    `;
    
    // Add notification to body
    document.body.appendChild(notification);
    
    // Add CSS for notification
    const style = document.createElement('style');
    style.textContent = `
        .notification {
            position: fixed;
            top: 20px;
            right: 20px;
            background-color: ${type === 'success' ? '#28a745' : '#dc3545'};
            color: white;
            padding: 15px 20px;
            border-radius: 5px;
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.2);
            z-index: 9999;
            transform: translateX(100%);
            animation: slideIn 0.3s forwards, slideOut 0.3s 2.7s forwards;
        }
        
        .notification-content {
            display: flex;
            align-items: center;
        }
        
        @keyframes slideIn {
            to { transform: translateX(0); }
        }
        
        @keyframes slideOut {
            to { transform: translateX(100%); }
        }
    `;
    
    document.head.appendChild(style);
    
    // Remove notification after animation completes
    setTimeout(() => {
        notification.remove();
        style.remove();
    }, 3000);
}

// Define bootstrap variable
// Remove redeclaration since bootstrap is already declared at the top
