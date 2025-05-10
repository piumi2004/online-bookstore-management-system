// Admin Sign Up Page JavaScript

document.addEventListener('DOMContentLoaded', function() {
    const adminSignupForm = document.getElementById('adminSignupForm');
    const signupMessage = document.getElementById('signupMessage');
    const passwordInput = document.getElementById('password');
    const strengthMeter = document.getElementById('strengthMeter');
    const strengthText = document.getElementById('strengthText');
    
    // Handle password input for strength meter
    if (passwordInput) {
        passwordInput.addEventListener('input', function() {
            updatePasswordStrength(this.value);
        });
    }
    
    // Handle form submission
    if (adminSignupForm) {
        adminSignupForm.addEventListener('submit', function(e) {
            e.preventDefault();
            
            // Get form values
            const firstName = document.getElementById('firstName').value;
            const lastName = document.getElementById('lastName').value;
            const employeeId = document.getElementById('employeeId').value;
            const email = document.getElementById('email').value;
            const password = document.getElementById('password').value;
            
            // Validate form
            if (!firstName || !lastName || !employeeId || !email || !password) {
                showMessage('Please fill in all fields', 'error');
                return;
            }
            
            // Validate email format
            if (!isValidEmail(email)) {
                showMessage('Please enter a valid email address', 'error');
                return;
            }
            
            // Validate password strength
            const passwordStrength = getPasswordStrength(password);
            if (passwordStrength < 2) {
                showMessage('Password is too weak. Please follow the requirements.', 'error');
                return;
            }
            
            // Register admin
            registerAdmin(firstName, lastName, employeeId, email, password);
        });
    }
    
    // Update password strength meter
    function updatePasswordStrength(password) {
        const strength = getPasswordStrength(password);
        
        // Reset classes
        strengthMeter.className = 'strength-meter-bar';
        
        // Update meter based on strength
        if (password.length === 0) {
            strengthText.textContent = 'Password strength';
        } else if (strength === 0) {
            strengthMeter.classList.add('weak');
            strengthText.textContent = 'Weak';
        } else if (strength === 1) {
            strengthMeter.classList.add('medium');
            strengthText.textContent = 'Medium';
        } else if (strength === 2) {
            strengthMeter.classList.add('strong');
            strengthText.textContent = 'Strong';
        } else {
            strengthMeter.classList.add('very-strong');
            strengthText.textContent = 'Very Strong';
        }
    }
    
    // Calculate password strength (0-3)
    function getPasswordStrength(password) {
        let strength = 0;
        
        // Length check
        if (password.length >= 8) {
            strength += 1;
        }
        
        // Character variety check
        const hasUppercase = /[A-Z]/.test(password);
        const hasLowercase = /[a-z]/.test(password);
        const hasNumbers = /[0-9]/.test(password);
        const hasSpecial = /[!@#$%^&*(),.?":{}|<>]/.test(password);
        
        if ((hasUppercase && hasLowercase) || (hasNumbers && hasSpecial)) {
            strength += 1;
        }
        
        if (hasUppercase && hasLowercase && hasNumbers && hasSpecial) {
            strength += 1;
        }
        
        return strength;
    }
    
    // Validate email format
    function isValidEmail(email) {
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        return emailRegex.test(email);
    }
    
    // Register admin function
    function registerAdmin(firstName, lastName, employeeId, email, password) {
        // In a real application, this would make an API call to register the admin
        // For this demo, we'll store in localStorage
        
        // Get existing admin data
        let admins = JSON.parse(localStorage.getItem('adminData')) || [];
        
        // Check if employee ID already exists
        if (admins.some(admin => admin.employeeId === employeeId)) {
            showMessage('Employee ID already exists', 'error');
            return;
        }
        
        // Check if email already exists
        if (admins.some(admin => admin.email === email)) {
            showMessage('Email already exists', 'error');
            return;
        }
        
        // Create new admin object
        const newAdmin = {
            id: admins.length > 0 ? Math.max(...admins.map(a => a.id)) + 1 : 1,
            firstName,
            lastName,
            employeeId,
            email,
            password, // In a real app, this would be hashed
            role: 'staff', // Default role
            status: 'active',
            createdAt: new Date().toISOString()
        };
        
        // Add to admins array
        admins.push(newAdmin);
        
        // Save to localStorage
        localStorage.setItem('adminData', JSON.stringify(admins));
        
        // Show success message
        showMessage('Registration successful! Redirecting to login...', 'success');
        
        // Redirect to login page after a short delay
        setTimeout(() => {
            window.location.href = 'admin-login.html';
        }, 2000);
    }
    
    // Show message function
    function showMessage(message, type) {
        signupMessage.textContent = message;
        signupMessage.className = 'form-message mt-3 text-center ' + type;
        
        // Clear message after 5 seconds if it's an error
        if (type === 'error') {
            setTimeout(() => {
                signupMessage.textContent = '';
                signupMessage.className = 'form-message mt-3 text-center';
            }, 5000);
        }
    }
});