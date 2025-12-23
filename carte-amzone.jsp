// Image thumbnail selection
const thumbnails = document.querySelectorAll('.thumbnail');
const mainImage = document.getElementById('mainImage');

thumbnails.forEach(thumbnail => {
    thumbnail.addEventListener('click', function() {
        // Remove active class from all thumbnails
        thumbnails.forEach(t => t.classList.remove('active'));
        
        // Add active class to clicked thumbnail
        this.classList.add('active');
        
        // Change main image
        const newImage = this.getAttribute('data-image');
        mainImage.src = newImage;
        mainImage.alt = this.querySelector('img').alt;
    });
});

// Color selection
const colorOptions = document.querySelectorAll('.color-option');
const selectedColor = document.querySelector('.selected-color');

colorOptions.forEach(option => {
    option.addEventListener('click', function() {
        // Remove active class from all color options
        colorOptions.forEach(o => o.classList.remove('active'));
        
        // Add active class to clicked option
        this.classList.add('active');
        
        // Update selected color text
        const color = this.getAttribute('data-color');
        selectedColor.textContent = color;
        
        // Change main image to match color
        const colorImage = this.getAttribute('data-image');
        mainImage.src = colorImage;
        
        // Update thumbnails to match color
        updateThumbnailsForColor(color);
    });
});

// Storage selection
const storageButtons = document.querySelectorAll('.storage-btn');

storageButtons.forEach(button => {
    button.addEventListener('click', function() {
        // Remove active class from all storage buttons
        storageButtons.forEach(b => b.classList.remove('active'));
        
        // Add active class to clicked button
        this.classList.add('active');
        
        // In a real app, you would update the price here
        const storage = this.textContent;
        console.log(`Storage selected: ${storage}`);
    });
});

// Add to cart functionality
const addToCartBtn = document.getElementById('addToCart');
const buyNowBtn = document.getElementById('buyNow');

if (addToCartBtn) {
    addToCartBtn.addEventListener('click', function() {
        const product = {
            name: document.querySelector('.product-title').textContent,
            color: selectedColor.textContent,
            price: document.querySelector('.current-price').textContent
        };
        
        // Show confirmation
        showNotification(`"${product.name}" ajouté au panier !`, 'success');
        
        // Animate button
        this.innerHTML = '<i class="fas fa-check"></i> Ajouté !';
        this.style.backgroundColor = '#007600';
        
        setTimeout(() => {
            this.innerHTML = '<i class="fas fa-shopping-cart"></i> Ajouter au panier';
            this.style.backgroundColor = '';
        }, 2000);
    });
}

// Buy now functionality
if (buyNowBtn) {
    buyNowBtn.addEventListener('click', function() {
        showNotification('Redirection vers le paiement...', 'info');
        // In a real app, you would redirect to checkout
    });
}

// Wishlist button
const wishlistBtn = document.querySelector('.wishlist-btn');

if (wishlistBtn) {
    wishlistBtn.addEventListener('click', function() {
        const icon = this.querySelector('i');
        
        if (icon.classList.contains('far')) {
            icon.classList.remove('far');
            icon.classList.add('fas');
            this.innerHTML = '<i class="fas fa-heart"></i> Retirer de la liste';
            showNotification('Ajouté à votre liste d\'envies', 'success');
        } else {
            icon.classList.remove('fas');
            icon.classList.add('far');
            this.innerHTML = '<i class="far fa-heart"></i> Ajouter à la liste d\'envies';
            showNotification('Retiré de votre liste d\'envies', 'info');
        }
    });
}

// Delivery option selection
const deliveryOptions = document.querySelectorAll('.delivery-options input[type="radio"]');

deliveryOptions.forEach(option => {
    option.addEventListener('change', function() {
        console.log(`Delivery option selected: ${this.id}`);
    });
});

// Helper function to update thumbnails based on color
function updateThumbnailsForColor(color) {
    // This is a simplified version
    // In a real app, you would have different thumbnails for each color
    const colorImages = {
        'Noir Sidéral': [
            'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
            'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
            'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
            'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80'
        ],
        'Argent': [
            'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
            'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
            'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
            'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80'
        ],
        'Or': [
            'https://images.unsplash.com/photo-1592899677977-9c10ca588bbd?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
            'https://images.unsplash.com/photo-1592899677977-9c10ca588bbd?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
            'https://images.unsplash.com/photo-1592899677977-9c10ca588bbd?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
            'https://images.unsplash.com/photo-1592899677977-9c10ca588bbd?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80'
        ],
        'Bleu': [
            'https://images.unsplash.com/photo-1592910147752-2d5d42c2487d?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
            'https://images.unsplash.com/photo-1592910147752-2d5d42c2487d?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
            'https://images.unsplash.com/photo-1592910147752-2d5d42c2487d?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
            'https://images.unsplash.com/photo-1592910147752-2d5d42c2487d?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80'
        ]
    };
    
    if (colorImages[color]) {
        const thumbnailImages = document.querySelectorAll('.thumbnail img');
        thumbnailImages.forEach((img, index) => {
            img.src = colorImages[color][index] || img.src;
        });
    }
}

// Notification system
function showNotification(message, type) {
    // Create notification element
    const notification = document.createElement('div');
    notification.className = `notification ${type}`;
    notification.innerHTML = `
        <i class="fas fa-${type === 'success' ? 'check-circle' : 'info-circle'}"></i>
        <span>${message}</span>
    `;
    
    // Style the notification
    notification.style.cssText = `
        position: fixed;
        top: 20px;
        right: 20px;
        background: ${type === 'success' ? '#d4edda' : '#d1ecf1'};
        color: ${type === 'success' ? '#155724' : '#0c5460'};
        padding: 15px 20px;
        border-radius: 4px;
        border: 1px solid ${type === 'success' ? '#c3e6cb' : '#bee5eb'};
        display: flex;
        align-items: center;
        gap: 10px;
        z-index: 10000;
        animation: slideIn 0.3s ease;
    `;
    
    // Add to page
    document.body.appendChild(notification);
    
    // Remove after 3 seconds
    setTimeout(() => {
        notification.style.animation = 'slideOut 0.3s ease';
        setTimeout(() => {
            document.body.removeChild(notification);
        }, 300);
    }, 3000);
}

// Add CSS animations for notifications
const style = document.createElement('style');
style.textContent = `
    @keyframes slideIn {
        from { transform: translateX(100%); opacity: 0; }
        to { transform: translateX(0); opacity: 1; }
    }
    
    @keyframes slideOut {
        from { transform: translateX(0); opacity: 1; }
        to { transform: translateX(100%); opacity: 0; }
    }
`;
document.head.appendChild(style);

// Initialize product rating
function initializeRating() {
    const ratingValue = 4.4;
    const stars = document.querySelectorAll('.stars i');
    
    stars.forEach((star, index) => {
        if (index < Math.floor(ratingValue)) {
            star.classList.add('fas');
            star.classList.remove('far');
        } else if (index === Math.floor(ratingValue) && ratingValue % 1 >= 0.5) {
            star.classList.add('fas');
            star.classList.remove('far');
        } else {
            star.classList.add('far');
            star.classList.remove('fas');
        }
    });
}

// Initialize on page load
document.addEventListener('DOMContentLoaded', initializeRating);