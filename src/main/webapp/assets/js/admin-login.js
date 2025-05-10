// Admin Login Page JavaScript

document.addEventListener('DOMContentLoaded', function() {
    const adminLoginForm = document.getElementById('adminLoginForm');
    const loginMessage = document.getElementById('loginMessage');
    
    // Handle form submission
    if (adminLoginForm) {
        adminLoginForm.addEventListener('submit', function(e) {
            e.preventDefault();
            
            // Get form values
            const employeeId = document.getElementById('employeeId').value;
            const password = document.getElementById('password').value;
            
            // Validate form
            if (!employeeId || !password) {
                showMessage('Please fill in all fields', 'error');
                return;
            }
            
            // Check hardcoded credentials for testing
            if (employeeId === '1001' && password === 'employee123') {
                // Login successful
                showMessage('Login successful! Redirecting...', 'success');
                
                // Store logged in admin info in sessionStorage
                sessionStorage.setItem('loggedInAdmin', JSON.stringify({
                    id: '1001',
                    firstName: 'Test',
                    lastName: 'Admin',
                    employeeId: '1001',
                    email: 'testadmin@example.com',
                    role: 'admin'
                }));
                
                // Redirect to admin dashboard after a short delay
                setTimeout(() => {
                    window.location.href = 'admin-dashboard.html';
                }, 1500);
                return;
            }
            
            // If hardcoded credentials don't match, attempt normal login
            loginAdmin(employeeId, password);
        });
    }
    
    // Login function
    function loginAdmin(employeeId, password) {
        // In a real application, this would make an API call to verify credentials
        // For this demo, we'll check against localStorage data
        
        // Get admin data from localStorage
        const admins = JSON.parse(localStorage.getItem('adminData')) || [];
        
        // Find admin with matching employee ID
        const admin = admins.find(admin => admin.employeeId === employeeId);
        
        if (!admin) {
            showMessage('Employee ID not found', 'error');
            return;
        }
        
        // Check password (in a real app, this would involve proper password hashing)
        if (admin.password !== password) {
            showMessage('Incorrect password', 'error');
            return;
        }
        
        // Login successful
        showMessage('Login successful! Redirecting...', 'success');
        
        // Store logged in admin info in sessionStorage
        sessionStorage.setItem('loggedInAdmin', JSON.stringify({
            id: admin.id,
            firstName: admin.firstName,
            lastName: admin.lastName,
            employeeId: admin.employeeId,
            email: admin.email,
            role: admin.role
        }));
        
        // Redirect to admin dashboard after a short delay
        setTimeout(() => {
            window.location.href = 'admin-dashboard.html';
        }, 1500);
    }
    
    // Show message function
    function showMessage(message, type) {
        loginMessage.textContent = message;
        loginMessage.className = 'form-message mt-3 text-center ' + type;
        
        // Clear message after 5 seconds if it's an error
        if (type === 'error') {
            setTimeout(() => {
                loginMessage.textContent = '';
                loginMessage.className = 'form-message mt-3 text-center';
            }, 5000);
        }
    }
    
    // Check if user is already logged in
    function checkLoggedInStatus() {
        const loggedInAdmin = sessionStorage.getItem('loggedInAdmin');
        
        if (loggedInAdmin) {
            // User is already logged in, redirect to dashboard
            window.location.href = 'admin-dashboard.html';
        }
    }
    
    // Check logged in status on page load
    checkLoggedInStatus();
});