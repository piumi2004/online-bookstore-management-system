// Admin Common JavaScript

document.addEventListener('DOMContentLoaded', function () {
    // Mobile menu toggle
    const mobileMenuToggle = document.getElementById('mobileMenuToggle');
    const mobileMenu = document.getElementById('mobileMenu');

    if (mobileMenuToggle && mobileMenu) {
        mobileMenuToggle.addEventListener('click', function () {
            mobileMenu.classList.toggle('show');
            mobileMenuToggle.innerHTML = mobileMenu.classList.contains('show')
                ? '<i class="fas fa-times me-2"></i> Close'
                : '<i class="fas fa-bars me-2"></i> Menu';
        });
    }

    // Close mobile menu on window resize
    window.addEventListener('resize', function () {
        if (window.innerWidth >= 768 && mobileMenu) {
            mobileMenu.classList.remove('show');
            if (mobileMenuToggle) {
                mobileMenuToggle.innerHTML = '<i class="fas fa-bars me-2"></i> Menu';
            }
        }
    });

    // Initialize tooltips
    const tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
    tooltipTriggerList.map(function (tooltipTriggerEl) {
        return new bootstrap.Tooltip(tooltipTriggerEl);
    });

    // Initialize popovers
    const popoverTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="popover"]'));
    popoverTriggerList.map(function (popoverTriggerEl) {
        return new bootstrap.Popover(popoverTriggerEl);
    });

    // Confirm delete modal setup
    const deleteModal = document.getElementById('deleteModal');
    if (deleteModal) {
        deleteModal.addEventListener('show.bs.modal', function (event) {
            const button = event.relatedTarget;
            const itemId = button.getAttribute('data-id');
            const modalTitle = deleteModal.querySelector('.modal-title');
            const modalBody = deleteModal.querySelector('.modal-body p');
            const confirmBtn = deleteModal.querySelector('#confirmDeleteBtn');

            modalTitle.textContent = "Confirm Delete";
            modalBody.textContent = "Are you sure you want to delete this admin? This action cannot be undone.";

            confirmBtn.setAttribute('data-id', itemId);
        });
    }

    // Export functionality
    const exportButtons = document.querySelectorAll('[id^="export"]');
    exportButtons.forEach(button => {
        button.addEventListener('click', function () {
            const format = this.id.replace('export', '').toLowerCase();
            exportData(format);
        });
    });
});

// Unified showNotification function
function showNotification(message, type = 'success') {
    const existingToast = document.querySelector('.toast-notification');
    if (existingToast) existingToast.remove();

    const toast = document.createElement('div');
    toast.className = `toast-notification ${type}`;
    toast.textContent = message;

    document.body.appendChild(toast);

    toast.classList.add('show');

    setTimeout(() => {
        toast.classList.remove('show');
        setTimeout(() => toast.remove(), 300);
    }, 3000);
}