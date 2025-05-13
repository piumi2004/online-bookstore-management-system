// Admin List Page JavaScript

// Declare bootstrap variable
const bootstrap = window.bootstrap;

// Declare showNotification variable (replace with your actual notification implementation)
function showNotification(message, type) {
    // Example using alert (replace with a better notification system)
    alert(`${type.toUpperCase()}: ${message}`);
}

document.addEventListener('DOMContentLoaded', function() {
    // Initialize admin data
    initializeAdminData();

    // Add Admin button
    const addAdminBtn = document.getElementById('addAdminBtn');
    if (addAdminBtn) {
        addAdminBtn.addEventListener('click', function() {
            openAdminModal();
        });
    }

    // Save Admin button
    const saveAdminBtn = document.getElementById('saveAdminBtn');
    if (saveAdminBtn) {
        saveAdminBtn.addEventListener('click', function() {
            saveAdmin();
        });
    }

    // Edit Admin buttons
    const editButtons = document.querySelectorAll('.edit-admin-btn');
    editButtons.forEach(button => {
        button.addEventListener('click', function() {
            const adminId = this.closest('.admin-card').getAttribute('data-id');
            openAdminModal(adminId);
        });
    });

    // Remove Admin buttons
    const removeButtons = document.querySelectorAll('.remove-admin-btn');
    removeButtons.forEach(button => {
        button.addEventListener('click', function() {
            const adminId = this.closest('.admin-card').getAttribute('data-id');
            openDeleteModal(adminId, 'admin');
        });
    });

    // Confirm Delete button
    const confirmDeleteBtn = document.getElementById('confirmDeleteBtn');
    if (confirmDeleteBtn) {
        confirmDeleteBtn.addEventListener('click', function() {
            const itemId = this.getAttribute('data-id');
            const itemType = this.getAttribute('data-type');

            if (itemType === 'admin') {
                deleteAdmin(itemId);
            }

            // Close modal
            const deleteModal = bootstrap.Modal.getInstance(document.getElementById('deleteModal'));
            deleteModal.hide();
        });
    }

    // Admin photo image preview
    const adminPhotoInput = document.getElementById('adminPhoto');
    if (adminPhotoInput) {
        adminPhotoInput.addEventListener('change', function() {
            const file = this.files[0];
            if (file) {
                const reader = new FileReader();
                const preview = document.createElement('img');
                preview.className = 'admin-form-img-preview';
                preview.id = 'adminPhotoPreview';

                // Remove existing preview if any
                const existingPreview = document.getElementById('adminPhotoPreview');
                if (existingPreview) {
                    existingPreview.remove();
                }

                reader.onload = function(e) {
                    preview.src = e.target.result;
                    preview.style.display = 'block';
                    adminPhotoInput.parentNode.appendChild(preview);
                };

                reader.readAsDataURL(file);
            }
        });
    }

    // Password strength meter
    const passwordInput = document.getElementById('adminPassword');
    if (passwordInput) {
        passwordInput.addEventListener('input', function() {
            checkPasswordStrength(this.value);
        });
    }

    // Password confirmation validation
    const confirmPasswordInput = document.getElementById('adminConfirmPassword');
    if (confirmPasswordInput) {
        confirmPasswordInput.addEventListener('input', function() {
            validatePasswordMatch();
        });
    }

    // Search functionality
    const searchInput = document.getElementById('adminSearch');
    const searchBtn = document.getElementById('adminSearchBtn');

    if (searchBtn && searchInput) {
        searchBtn.addEventListener('click', function() {
            searchAdmins(searchInput.value);
        });

        searchInput.addEventListener('keyup', function(e) {
            if (e.key === 'Enter') {
                searchAdmins(this.value);
            }
        });
    }

    // Filter and sort functionality
    const roleFilter = document.getElementById('roleFilter');
    const statusFilter = document.getElementById('statusFilter');
    const sortOptions = document.getElementById('sortOptions');

    if (roleFilter && statusFilter && sortOptions) {
        roleFilter.addEventListener('change', applyFilters);
        statusFilter.addEventListener('change', applyFilters);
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

            // In a real application, you would load the appropriate page of admins here
            // For this demo, we'll just scroll to the top of the admins section
            document.getElementById('adminGrid').scrollIntoView({ behavior: 'smooth' });
        });
    });
});


// Fetch admins from backend
async function fetchAdminsFromServer() {
    try {
        const response = await fetch('/onlinebookstoremanagementsystem/admin/list');
        if (!response.ok) throw new Error("Failed to load admins");
        const admins = await response.json();
        window.serverAdmins = admins;
        renderAdmins(admins);
    } catch (err) {
        console.error(err);
        showNotification("Failed to load admins", "error");
    }
}

// Render admin cards dynamically
function renderAdmins(admins) {
    const adminGrid = document.getElementById('adminGrid');
    adminGrid.innerHTML = ""; // Clear existing cards

    if (!admins || admins.length === 0) {
        adminGrid.innerHTML = "<p>No admins found.</p>";
        return;
    }

    admins.forEach(admin => {
        const card = document.createElement('div');
        card.className = 'col-md-3 col-sm-6 mb-4';
        card.setAttribute('data-id', admin.id); // Make sure your AdminUser model returns an 'id'
        card.setAttribute('data-role', admin.role);
        card.setAttribute('data-status', admin.status || 'active');

        card.innerHTML = `
            <div class="admin-card">
                <div class="admin-img-container">
                    <img src="${admin.image || 'images/admin-profile.jpg'}" alt="${admin.firstName} ${admin.lastName}" class="admin-img">
                </div>
                <div class="admin-info">
                    <h5 class="admin-name">${admin.firstName} ${admin.lastName}</h5>
                    <p class="admin-role">${admin.role}</p>
                    <p class="admin-employee-id">Employee ID: ${admin.employeeId}</p>
                    <p class="admin-email">Email: ${admin.email}</p>
                    <p class="admin-phone">Phone: ${admin.phoneNumber}</p>
                    <div class="admin-actions">
                        <button class="btn btn-sm btn-outline-danger remove-admin-btn">Remove</button>
                        <button class="btn btn-sm btn-outline-primary edit-admin-btn">Edit</button>
                    </div>
                </div>
            </div>
        `;
        adminGrid.appendChild(card);
    });

    attachCardEventListeners();
}

// Attach event listeners to dynamically added buttons
function attachCardEventListeners() {
    document.querySelectorAll('.remove-admin-btn').forEach(button => {
        button.addEventListener('click', function () {
            const adminId = this.closest('.admin-card').getAttribute('data-id');
            openDeleteModal(adminId, 'admin');
        });
    });

    document.querySelectorAll('.edit-admin-btn').forEach(button => {
        button.addEventListener('click', function () {
            const adminId = this.closest('.admin-card').getAttribute('data-id');
            openAdminModal(adminId);
        });
    });
}

// Open admin modal for add/edit
function openAdminModal(adminId = null) {
    const modal = new bootstrap.Modal(document.getElementById('adminModal'));
    const modalTitle = document.getElementById('adminModalLabel');
    const adminForm = document.getElementById('adminForm');

    // Clear previous form data
    adminForm.reset();

    // Remove existing preview if any
    const existingPreview = document.getElementById('adminPhotoPreview');
    if (existingPreview) {
        existingPreview.remove();
    }

    // Remove password strength meter if exists
    const existingMeter = document.querySelector('.password-strength-meter');
    if (existingMeter) {
        existingMeter.remove();
    }

    if (adminId) {
        // Edit mode
        modalTitle.textContent = 'Edit Admin';

        // Get admin data
        const admins = JSON.parse(localStorage.getItem('adminData')) || [];
        const admin = admins.find(a => a.id == adminId);

        if (admin) {
            // Fill form with admin data
            document.getElementById('adminFirstName').value = admin.firstName;
            document.getElementById('adminLastName').value = admin.lastName;
            document.getElementById('adminEmail').value = admin.email;
            document.getElementById('adminPhone').value = admin.phone;
            document.getElementById('adminRole').value = admin.role;
            document.getElementById('adminEmployeeId').value = admin.employeeId;
            document.getElementById('adminStatus').checked = admin.status === 'active';

            // Hide password fields for edit mode
            document.getElementById('adminPassword').parentNode.parentNode.style.display = 'none';

            // Create image preview if available
            if (admin.image) {
                const preview = document.createElement('img');
                preview.src = admin.image;
                preview.className = 'admin-form-img-preview';
                preview.id = 'adminPhotoPreview';
                preview.style.display = 'block';

                const adminPhotoInput = document.getElementById('adminPhoto');
                if (adminPhotoInput) {
                    adminPhotoInput.parentNode.appendChild(preview);
                }
            }

            // Set data-id attribute for the save button
            document.getElementById('saveAdminBtn').setAttribute('data-id', adminId);
        }
    } else {
        // Add mode
        modalTitle.textContent = 'Add New Admin';
        document.getElementById('saveAdminBtn').removeAttribute('data-id');

        // Show password fields for add mode
        document.getElementById('adminPassword').parentNode.parentNode.style.display = '';

        // Create password strength meter
        createPasswordStrengthMeter();
    }

    modal.show();
}

// Create password strength meter
function createPasswordStrengthMeter() {
    const passwordInput = document.getElementById('adminPassword');

    if (passwordInput) {
        const meterContainer = document.createElement('div');
        meterContainer.className = 'password-strength-meter';

        const meterFill = document.createElement('div');
        meterFill.className = 'password-strength-meter-fill';
        meterFill.style.width = '0%';

        const meterText = document.createElement('div');
        meterText.className = 'password-strength-text';

        meterContainer.appendChild(meterFill);
        passwordInput.parentNode.appendChild(meterContainer);
        passwordInput.parentNode.appendChild(meterText);
    }
}

// Check password strength
function checkPasswordStrength(password) {
    const meterFill = document.querySelector('.password-strength-meter-fill');
    const meterText = document.querySelector('.password-strength-text');

    if (!meterFill || !meterText) return;

    // Calculate password strength
    let strength = 0;

    // Length check
    if (password.length >= 8) strength += 25;

    // Contains lowercase letters
    if (/[a-z]/.test(password)) strength += 25;

    // Contains uppercase letters
    if (/[A-Z]/.test(password)) strength += 25;

    // Contains numbers or special characters
    if (/[0-9!@#$%^&*(),.?":{}|<>]/.test(password)) strength += 25;

    // Update meter
    meterFill.style.width = strength + '%';

    // Set color based on strength
    if (strength < 25) {
        meterFill.style.backgroundColor = '#ff4d4d';
        meterText.textContent = 'Very Weak';
    } else if (strength < 50) {
        meterFill.style.backgroundColor = '#ffa64d';
        meterText.textContent = 'Weak';
    } else if (strength < 75) {
        meterFill.style.backgroundColor = '#ffff4d';
        meterText.textContent = 'Medium';
    } else if (strength < 100) {
        meterFill.style.backgroundColor = '#4dff4d';
        meterText.textContent = 'Strong';
    } else {
        meterFill.style.backgroundColor = '#4d4dff';
        meterText.textContent = 'Very Strong';
    }
}

// Validate password match
function validatePasswordMatch() {
    const password = document.getElementById('adminPassword').value;
    const confirmPassword = document.getElementById('adminConfirmPassword').value;

    if (confirmPassword && password !== confirmPassword) {
        document.getElementById('adminConfirmPassword').setCustomValidity('Passwords do not match');
    } else {
        document.getElementById('adminConfirmPassword').setCustomValidity('');
    }
}

// Save admin data
function saveAdmin() {
    const adminForm = document.getElementById('adminForm');

    // Basic form validation
    if (!adminForm.checkValidity()) {
        adminForm.reportValidity();
        return;
    }

    // Get form data
    const adminId = document.getElementById('saveAdminBtn').getAttribute('data-id');
    const firstName = document.getElementById('adminFirstName').value;
    const lastName = document.getElementById('adminLastName').value;
    const email = document.getElementById('adminEmail').value;
    const phone = document.getElementById('adminPhone').value;
    const role = document.getElementById('adminRole').value;
    const employeeId = document.getElementById('adminEmployeeId').value;
    const status = document.getElementById('adminStatus').checked ? 'active' : 'inactive';

    // Get image if available
    let image = 'images/admin-profile.jpg'; // Default image
    const preview = document.getElementById('adminPhotoPreview');
    if (preview) {
        image = preview.src;
    }

    // Get existing admins
    let admins = JSON.parse(localStorage.getItem('adminData')) || [];

    if (adminId) {
        // Update existing admin
        const index = admins.findIndex(a => a.id == adminId);
        if (index !== -1) {
            admins[index] = {
                ...admins[index],
                firstName,
                lastName,
                email,
                phone,
                role,
                employeeId,
                status,
                image
            };

            showNotification('Admin updated successfully!', 'success');
        }
    } else {
        // Validate password match
        const password = document.getElementById('adminPassword').value;
        const confirmPassword = document.getElementById('adminConfirmPassword').value;

        if (password !== confirmPassword) {
            showNotification('Passwords do not match!', 'error');
            return;
        }

        // Add new admin
        const newId = admins.length > 0 ? Math.max(...admins.map(a => a.id)) + 1 : 1;

        admins.push({
            id: newId,
            firstName,
            lastName,
            email,
            phone,
            role,
            employeeId,
            status,
            image,
            password // In a real app, this would be hashed
        });

        showNotification('Admin added successfully!', 'success');
    }

    // Save updated admins to localStorage
    localStorage.setItem('adminData', JSON.stringify(admins));

    // Close modal
    const modal = bootstrap.Modal.getInstance(document.getElementById('adminModal'));
    modal.hide();

    // In a real application, you would refresh the admin list here
    // For this demo, we'll just reload the page
    setTimeout(() => {
        window.location.reload();
    }, 1500);
}

// Open delete confirmation modal
function openDeleteModal(itemId, itemType) {
    const deleteModal = new bootstrap.Modal(document.getElementById('deleteModal'));
    const confirmBtn = document.getElementById('confirmDeleteBtn');

    confirmBtn.setAttribute('data-id', itemId);
    confirmBtn.setAttribute('data-type', itemType);

    deleteModal.show();
}

// Delete admin
function deleteAdmin(adminId) {
    // Get existing admins
    let admins = JSON.parse(localStorage.getItem('adminData')) || [];

    // Remove admin with matching ID
    admins = admins.filter(admin => admin.id != adminId);

    // Save updated admins to localStorage
    localStorage.setItem('adminData', JSON.stringify(admins));

    // Show success notification
    showNotification('Admin deleted successfully!', 'success');

    // In a real application, you would refresh the admin list here
    // For this demo, we'll just reload the page
    setTimeout(() => {
        window.location.reload();
    }, 1500);
}

// Search admins
function searchAdmins(query) {
    if (!query) {
        // If search query is empty, reset filters
        resetFilters();
        return;
    }

    query = query.toLowerCase().trim();

    const adminCards = document.querySelectorAll('.admin-card');
    let visibleCount = 0;

    adminCards.forEach(card => {
        const name = card.querySelector('.admin-name').textContent.toLowerCase();
        const role = card.querySelector('.admin-role').textContent.toLowerCase();
        const email = card.querySelector('.admin-email').textContent.toLowerCase();
        const employeeId = card.querySelector('.admin-employee-id').textContent.toLowerCase();

        if (name.includes(query) || role.includes(query) || email.includes(query) || employeeId.includes(query)) {
            card.closest('.col-md-3').style.display = '';
            visibleCount++;
        } else {
            card.closest('.col-md-3').style.display = 'none';
        }
    });

    // Update results count if needed

    // Show notification if no results
    if (visibleCount === 0) {
        showNotification('No admins found matching your search.', 'error');
    }
}

// Apply filters
function applyFilters() {
    const roleFilter = document.getElementById('roleFilter').value;
    const statusFilter = document.getElementById('statusFilter').value;
    const sortOption = document.getElementById('sortOptions').value;

    const adminCards = document.querySelectorAll('.admin-card');
    let visibleCount = 0;

    // First, filter the admins
    adminCards.forEach(card => {
        const role = card.getAttribute('data-role') || '';
        const status = card.getAttribute('data-status') || '';

        let showCard = true;

        // Apply role filter
        if (roleFilter && role !== roleFilter) {
            showCard = false;
        }

        // Apply status filter
        if (statusFilter && status !== statusFilter) {
            showCard = false;
        }

        if (showCard) {
            card.closest('.col-md-3').style.display = '';
            visibleCount++;
        } else {
            card.closest('.col-md-3').style.display = 'none';
        }
    });

    // Then, sort the visible admins
    if (sortOption) {
        sortAdmins(sortOption);
    }
}

// Sort admins
function sortAdmins(sortOption) {
    const adminGrid = document.getElementById('adminGrid');
    const rows = Array.from(adminGrid.querySelectorAll('.row'));

    rows.forEach(row => {
        const cards = Array.from(row.querySelectorAll('.col-md-3')).filter(card => card.style.display !== 'none');

        cards.sort((a, b) => {
            const cardA = a.querySelector('.admin-card');
            const cardB = b.querySelector('.admin-card');

            if (sortOption === 'name-asc') {
                const nameA = cardA.querySelector('.admin-name').textContent;
                const nameB = cardB.querySelector('.admin-name').textContent;
                return nameA.localeCompare(nameB);
            } else if (sortOption === 'name-desc') {
                const nameA = cardA.querySelector('.admin-name').textContent;
                const nameB = cardB.querySelector('.admin-name').textContent;
                return nameB.localeCompare(nameA);
            } else if (sortOption === 'role-asc') {
                const roleA = cardA.querySelector('.admin-role').textContent;
                const roleB = cardB.querySelector('.admin-role').textContent;
                return roleA.localeCompare(roleB);
            } else if (sortOption === 'role-desc') {
                const roleA = cardA.querySelector('.admin-role').textContent;
                const roleB = cardB.querySelector('.admin-role').textContent;
                return roleB.localeCompare(roleA);
            } else if (sortOption === 'id-asc') {
                const idA = cardA.querySelector('.admin-employee-id').textContent.replace('Employee ID: ', '');
                const idB = cardB.querySelector('.admin-employee-id').textContent.replace('Employee ID: ', '');
                return idA.localeCompare(idB);
            } else if (sortOption === 'id-desc') {
                const idA = cardA.querySelector('.admin-employee-id').textContent.replace('Employee ID: ', '');
                const idB = cardB.querySelector('.admin-employee-id').textContent.replace('Employee ID: ', '');
                return idB.localeCompare(idA);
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
    const roleFilter = document.getElementById('roleFilter');
    const statusFilter = document.getElementById('statusFilter');
    const sortOptions = document.getElementById('sortOptions');
    const searchInput = document.getElementById('adminSearch');

    if (roleFilter) roleFilter.value = '';
    if (statusFilter) statusFilter.value = '';
    if (sortOptions) sortOptions.value = 'name-asc';
    if (searchInput) searchInput.value = '';

    // Show all admins
    const adminCards = document.querySelectorAll('.col-md-3');
    adminCards.forEach(card => {
        card.style.display = '';
    });
}


document.addEventListener('DOMContentLoaded', function() {
    loadAdminList();
    setupFilters();
});

function loadAdminList() {
    fetch('list')
        .then(response => response.json())
        .then(admins => {
            displayAdmins(admins);
        })
        .catch(error => {
            console.error('Error loading admin list:', error);
            document.getElementById('adminGrid').innerHTML = '<div class="alert alert-danger">Error loading admin list</div>';
        });
}

function displayAdmins(admins) {
    const adminGrid = document.getElementById('adminGrid');
    adminGrid.innerHTML = '';

    admins.forEach(admin => {
        const adminCard = document.createElement('div');
        adminCard.className = 'admin-card';
        adminCard.innerHTML = `
            <div class="admin-card-header">
                <h4>${admin.firstName} ${admin.lastName}</h4>
                <span class="admin-role">${admin.role}</span>
            </div>
            <div class="admin-card-body">
                <p><i class="fas fa-id-badge me-2"></i>${admin.adminID}</p>
                <p><i class="fas fa-envelope me-2"></i>${admin.email}</p>
                <p><i class="fas fa-phone me-2"></i>${admin.phoneNumber || 'N/A'}</p>
            </div>
            <div class="admin-card-actions">
                <button class="btn btn-edit" onclick="editAdmin('${admin.adminID}')">
                    <i class="fas fa-edit"></i>
                </button>
                <button class="btn btn-delete" onclick="deleteAdmin('${admin.adminID}')">
                    <i class="fas fa-trash"></i>
                </button>
            </div>
        `;
        adminGrid.appendChild(adminCard);
    });
}

function setupFilters() {
    // Role filter
    document.getElementById('roleFilter').addEventListener('change', filterAdmins);
    // Status filter
    document.getElementById('statusFilter').addEventListener('change', filterAdmins);
    // Sort options
    document.getElementById('sortOptions').addEventListener('change', filterAdmins);
    // Search
    document.getElementById('adminSearch').addEventListener('input', filterAdmins);
}

function filterAdmins() {
    // Implement filtering logic here
    loadAdminList(); // For now, just reload the list
}

function editAdmin(adminId) {
    // Implement edit functionality
    console.log('Edit admin:', adminId);
}

function deleteAdmin(adminId) {
    if (confirm('Are you sure you want to delete this admin?')) {
        fetch(`remove?empId=${adminId}`, {
            method: 'GET'
        })
            .then(response => {
                if (response.ok) {
                    loadAdminList();
                } else {
                    throw new Error('Failed to delete admin');
                }
            })
            .catch(error => {
                console.error('Error deleting admin:', error);
                alert('Failed to delete admin');
            });
    }
}

function createAdminCard(admin) {
    const card = document.createElement('div');
    card.className = 'admin-card';
    card.innerHTML = `
        <div class="admin-img-container">
            <img src="${admin.image || '../../assets/images/default-admin.jpg'}" alt="Admin" class="admin-img">
        </div>
        <div class="admin-info">
            <h3 class="admin-name">${admin.firstName} ${admin.lastName}</h3>
            <p class="admin-role">${admin.role}</p>
            <p class="admin-employee-id">Employee ID: ${admin.adminID}</p>
            <p class="admin-email">${admin.email}</p>
            <p class="admin-phone">${admin.phoneNumber}</p>
            <div class="admin-actions">
                <button class="btn btn-outline-primary" onclick="viewAdmin('${admin.adminID}')">View</button>
                <button class="btn btn-outline-danger" onclick="deleteAdmin('${admin.adminID}')">Remove</button>
            </div>
        </div>
    `;
    return card;
}