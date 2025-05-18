// Admin Profile Page JavaScript

document.addEventListener('DOMContentLoaded', function() {
    // Check if user is logged in
    checkLoggedInStatus();
    
    // Load admin profile data
    loadAdminProfile();
    
    // Handle profile form submission
    const adminProfileForm = document.getElementById('adminProfileForm');
    if (adminProfileForm) {
        adminProfileForm.addEventListener('submit', function(e) {
            e.preventDefault();
            updateAdminProfile();
        });
    }
    
    // Mobile menu toggle
    const mobileMenuToggle = document.getElementById('mobileMenuToggle');
    const mobileMenu = document.getElementById('mobileMenu');
    
    if (mobileMenuToggle && mobileMenu) {
        mobileMenuToggle.addEventListener('click', function() {
            if (mobileMenu.style.display === 'block') {
                mobileMenu.style.display = 'none';
                mobileMenuToggle.innerHTML = '<i class="fas fa-bars me-2"></i> Menu';
            } else {
                mobileMenu.style.display = 'block';
                mobileMenuToggle.innerHTML = '<i class="fas fa-times me-2"></i> Close';
            }
        });
    }
});

// Check if user is logged in
function checkLoggedInStatus() {
    const loggedInAdmin = sessionStorage.getItem('loggedInAdmin');
    
    if (!loggedInAdmin) {
        // User is not logged in, redirect to login page
        window.location.href = 'admin-login.html';
    }
}

// Load admin profile data
function loadAdminProfile() {
    // Get logged in admin data
    const loggedInAdmin = JSON.parse(sessionStorage.getItem('loggedInAdmin'));
    
    if (!loggedInAdmin) {
        return;
    }
    
    // Get admin data from localStorage
    const admins = JSON.parse(localStorage.getItem('adminData')) || [];
    const admin = admins.find(a => a.id === loggedInAdmin.id);
    
    if (!admin) {
        return;
    }
    
    // Update profile form
    document.getElementById('firstName').value = admin.firstName || '';
    document.getElementById('lastName').value = admin.lastName || '';
    document.getElementById('employeeId').value = admin.employeeId || '';
    document.getElementById('email').value = admin.email || '';
    document.getElementById('phone').value = admin.phone || '';
    
    // Update admin name in sidebar and welcome message
    const adminName = document.getElementById('adminName');
    const welcomeMessage = document.getElementById('welcomeMessage');
    
    if (adminName) {
        adminName.textContent = `${admin.firstName} ${admin.lastName}`;
    }
    
    if (welcomeMessage) {
        welcomeMessage.textContent = `Welcome to Chapters and Beyond, ${admin.firstName} ${admin.lastName} !`;
    }
    
    // Update admin avatar if available
    const adminAvatar = document.getElementById('adminAvatar');
    if (adminAvatar && admin.image) {
        adminAvatar.src = admin.image;
    }
}

// Update admin profile
function updateAdminProfile() {
    // Get form values
    const firstName = document.getElementById('firstName').value;
    const lastName = document.getElementById('lastName').value;
    const email = document.getElementById('email').value;
    const phone = document.getElementById('phone').value;
    
    // Validate form
    if (!firstName || !lastName || !email) {
        showMessage('Please fill in all required fields', 'error');
        return;
    }
    
    // Validate email format
    if (!isValidEmail(email)) {
        showMessage('Please enter a valid email address', 'error');
        return;
    }
    
    // Get logged in admin data
    const loggedInAdmin = JSON.parse(sessionStorage.getItem('loggedInAdmin'));
    
    if (!loggedInAdmin) {
        showMessage('Session expired. Please log in again.', 'error');
        setTimeout(() => {
            window.location.href = 'admin-login.html';
        }, 2000);
        return;
    }
    
    // Get admin data from localStorage
    let admins = JSON.parse(localStorage.getItem('adminData')) || [];
    const adminIndex = admins.findIndex(a => a.id === loggedInAdmin.id);
    
    if (adminIndex === -1) {
        showMessage('Admin not found. Please log in again.', 'error');
        setTimeout(() => {
            window.location.href = 'admin-login.html';
        }, 2000);
        return;
    }
    
    // Update admin data
    admins[adminIndex] = {
        ...admins[adminIndex],
        firstName,
        lastName,
        email,
        phone
    };
    
    // Save updated admin data to localStorage
    localStorage.setItem('adminData', JSON.stringify(admins));
    
    // Update session storage
    const updatedAdmin = {
        ...loggedInAdmin,
        firstName,
        lastName,
        email
    };
    sessionStorage.setItem('loggedInAdmin', JSON.stringify(updatedAdmin));
    
    // Update UI
    const adminName = document.getElementById('adminName');
    const welcomeMessage = document.getElementById('welcomeMessage');
    
    if (adminName) {
        adminName.textContent = `${firstName} ${lastName}`;
    }
    
    if (welcomeMessage) {
        welcomeMessage.textContent = `Welcome to Chapters and Beyond, ${firstName} ${lastName} !`;
    }
    
    // Show success message
    showMessage('Profile updated successfully!', 'success');
}

// Validate email format
function isValidEmail(email) {
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return emailRegex.test(email);
}

// Show message function
function showMessage(message, type) {
    const profileMessage = document.getElementById('profileMessage');
    
    if (profileMessage) {
        profileMessage.textContent = message;
        profileMessage.className = 'form-message mt-3 ' + type;
        
        // Clear message after 5 seconds
        setTimeout(() => {
            profileMessage.textContent = '';
            profileMessage.className = 'form-message mt-3';
        }, 5000);
    }
}