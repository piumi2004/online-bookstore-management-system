// Index page specific JavaScript

document.addEventListener('DOMContentLoaded', function() {
    // Featured books carousel functionality
    const bestSellingBooks = document.getElementById('bestSellingBooks');
    
    // Newsletter form submission
    const newsletterForm = document.getElementById('newsletterForm');
    const newsletterSuccess = document.getElementById('newsletterSuccess');
    
    if (newsletterForm) {
        newsletterForm.addEventListener('submit', function(e) {
            e.preventDefault();
            
            // Get email value
            const email = document.getElementById('newsletterEmail').value;
            const privacyCheck = document.getElementById('privacyCheck').checked;
            
            if (email && privacyCheck) {
                // In a real application, you would send this to a server
                console.log('Newsletter subscription for:', email);
                
                // Show success message
                newsletterSuccess.classList.remove('d-none');
                
                // Reset form
                newsletterForm.reset();
                
                // Hide success message after 5 seconds
                setTimeout(() => {
                    newsletterSuccess.classList.add('d-none');
                }, 5000);
            }
        });
    }
    
    // Hero section animation
    const heroContent = document.querySelector('.hero-content');
    if (heroContent) {
        // Add animation class after a short delay
        setTimeout(() => {
            heroContent.classList.add('animate__animated', 'animate__fadeIn');
        }, 300);
    }
    
    // Book hover effect with additional information
    const bookCards = document.querySelectorAll('.book-card');
    bookCards.forEach(card => {
        card.addEventListener('mouseenter', function() {
            // You could add additional effects here
            this.style.zIndex = '10';
        });
        
        card.addEventListener('mouseleave', function() {
            this.style.zIndex = '1';
        });
        
        // Make the entire card clickable
        card.addEventListener('click', function(e) {
            // Don't navigate if clicking on the add to cart button
            if (!e.target.closest('.add-to-cart-btn')) {
                const bookId = this.getAttribute('data-book-id');
                window.location.href = `product.html?id=${bookId}`;
            }
        });
    });
});