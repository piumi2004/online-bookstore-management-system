// Common JavaScript functionality for all pages

// Cart functionality
let cartItems = JSON.parse(localStorage.getItem('cartItems')) || [];
updateCartCount();

// Mobile menu toggle
document.addEventListener('DOMContentLoaded', function() {
    const mobileMenuToggle = document.getElementById('mobileMenuToggle');
    const mobileMenu = document.getElementById('mobileMenu');
    
    if (mobileMenuToggle && mobileMenu) {
        mobileMenuToggle.addEventListener('click', function() {
            mobileMenu.classList.toggle('show');
        });
    }
    
    // Add to cart buttons
    const addToCartButtons = document.querySelectorAll('.add-to-cart-btn');
    addToCartButtons.forEach(button => {
        button.addEventListener('click', function() {
            const bookCard = this.closest('.book-card');
            const bookId = bookCard.getAttribute('data-book-id');
            const bookTitle = bookCard.querySelector('.book-title').textContent;
            const bookPrice = bookCard.querySelector('.book-price').textContent;
            const bookImage = bookCard.querySelector('.book-img').getAttribute('src');
            
            addToCart({
                id: bookId,
                title: bookTitle,
                price: bookPrice,
                image: bookImage,
                quantity: 1
            });
            
            showCartNotification();
        });
    });
    
    // Search functionality
    const searchForm = document.querySelector('.search-container form');
    if (searchForm) {
        searchForm.addEventListener('submit', function(e) {
            e.preventDefault();
            const searchInput = document.getElementById('searchInput');
            if (searchInput && searchInput.value.trim() !== '') {
                // Store search term in session storage
                sessionStorage.setItem('searchTerm', searchInput.value.trim());
                // Redirect to search results page
                window.location.href = 'search-results.html';
            }
        });
    }
});

// Add item to cart
function addToCart(item) {
    const existingItem = cartItems.find(cartItem => cartItem.id === item.id);
    
    if (existingItem) {
        existingItem.quantity += item.quantity;
    } else {
        cartItems.push(item);
    }
    
    // Save to localStorage
    localStorage.setItem('cartItems', JSON.stringify(cartItems));
    
    // Update cart count
    updateCartCount();
}

// Update cart count display
function updateCartCount() {
    const cartCountElements = document.querySelectorAll('.cart-count');
    const itemCount = cartItems.reduce((total, item) => total + item.quantity, 0);
    
    cartCountElements.forEach(element => {
        element.textContent = itemCount;
    });
}

// Show cart notification
function showCartNotification() {
    const cartNotification = document.getElementById('cartNotification');
    const toast = new bootstrap.Toast(cartNotification);
    toast.show();
}