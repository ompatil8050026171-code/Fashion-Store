<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="partials/header.jsp" %>

<style>
.success-container {
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    padding: 20px;
    position: relative;
    overflow: hidden;
}

/* ANIMATED BACKGROUND ELEMENTS */
.bg-element {
    position: absolute;
    border-radius: 50%;
    opacity: 0.1;
    animation: float 6s ease-in-out infinite;
}

.bg-element:nth-child(1) {
    width: 300px;
    height: 300px;
    top: -50px;
    left: -100px;
    background: #ff6b6b;
    animation-delay: 0s;
}

.bg-element:nth-child(2) {
    width: 200px;
    height: 200px;
    bottom: -50px;
    right: -100px;
    background: #4ecdc4;
    animation-delay: 2s;
}

@keyframes float {
    0%, 100% { transform: translateY(0px); }
    50% { transform: translateY(30px); }
}

.success-card {
    background: rgba(255, 255, 255, 0.95);
    backdrop-filter: blur(20px);
    border-radius: 30px;
    padding: 50px 40px;
    max-width: 500px;
    width: 100%;
    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
    text-align: center;
    position: relative;
    z-index: 10;
    animation: slideInUp 0.6s ease-out;
}

@keyframes slideInUp {
    from {
        opacity: 0;
        transform: translateY(50px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

/* DELIVERY BOY ANIMATION */
.delivery-section {
    margin-bottom: 40px;
    height: 250px;
    position: relative;
    display: flex;
    align-items: center;
    justify-content: center;
}

.delivery-bike-container {
    position: relative;
    width: 100%;
    height: 200px;
    display: flex;
    align-items: center;
    justify-content: center;
}

/* BIKE AND RIDER ANIMATION */
.bike-and-rider {
    display: flex;
    align-items: flex-end;
    animation: rideBike 3s ease-in-out infinite;
}

@keyframes rideBike {
    0% {
        transform: translateX(-150px);
    }
    50% {
        transform: translateX(150px);
    }
    100% {
        transform: translateX(-150px);
    }
}

/* DELIVERY BOY (USING SVG-LIKE UNICODE) */
.delivery-boy {
    font-size: 80px;
    margin-right: 20px;
    animation: bounceRider 1.5s ease-in-out infinite;
}

@keyframes bounceRider {
    0%, 100% { transform: translateY(0px); }
    50% { transform: translateY(-10px); }
}

/* BIKE WHEELS SPINNING */
.wheel {
    width: 40px;
    height: 40px;
    border: 3px solid #ff6b6b;
    border-radius: 50%;
    display: inline-block;
    position: relative;
    margin: 0 5px;
    animation: spin 0.8s linear infinite;
}

.wheel::before,
.wheel::after {
    content: '';
    position: absolute;
    width: 2px;
    height: 40px;
    background: #ff6b6b;
    left: 50%;
    top: 50%;
    transform: translate(-50%, -50%);
}

.wheel::after {
    transform: translate(-50%, -50%) rotate(90deg);
}

@keyframes spin {
    0% { transform: rotate(0deg); }
    100% { transform: rotate(360deg); }
}

.bike-frame {
    display: flex;
    align-items: center;
    gap: 3px;
}

/* SUCCESS MESSAGE */
.success-title {
    font-size: 2.5rem;
    font-weight: 700;
    color: #333;
    margin: 20px 0 10px;
}

.success-title span {
    background: linear-gradient(45deg, #ff6b6b, #4ecdc4);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
}

.success-subtitle {
    font-size: 1.1rem;
    color: #666;
    margin-bottom: 30px;
    line-height: 1.6;
}

/* ORDER DETAILS */
.order-details-box {
    background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
    border-radius: 15px;
    padding: 20px;
    margin: 30px 0;
    border-left: 4px solid #ff6b6b;
}

.order-detail-row {
    display: flex;
    justify-content: space-between;
    padding: 10px 0;
    color: #555;
}

.order-detail-label {
    font-weight: 600;
    color: #333;
}

.order-detail-value {
    color: #ff6b6b;
    font-weight: 700;
}

/* BUTTONS */
.button-group {
    display: flex;
    gap: 15px;
    margin-top: 30px;
    flex-wrap: wrap;
}

.btn-primary-custom {
    flex: 1;
    min-width: 150px;
    padding: 14px 30px;
    background: linear-gradient(45deg, #ff6b6b, #4ecdc4);
    color: white;
    border: none;
    border-radius: 25px;
    font-weight: 600;
    font-size: 1rem;
    cursor: pointer;
    transition: all 0.3s ease;
    text-decoration: none;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
}

.btn-primary-custom:hover {
    background: linear-gradient(45deg, #4ecdc4, #ff6b6b);
    transform: scale(1.05);
    box-shadow: 0 10px 30px rgba(255, 107, 107, 0.3);
    color: white;
}

.btn-secondary-custom {
    flex: 1;
    min-width: 150px;
    padding: 14px 30px;
    background: white;
    color: #ff6b6b;
    border: 2px solid #ff6b6b;
    border-radius: 25px;
    font-weight: 600;
    font-size: 1rem;
    cursor: pointer;
    transition: all 0.3s ease;
    text-decoration: none;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
}

.btn-secondary-custom:hover {
    background: #ff6b6b;
    color: white;
    transform: scale(1.05);
}

/* CHECKMARK ANIMATION */
.checkmark {
    width: 80px;
    height: 80px;
    margin: 0 auto 20px;
    border: 4px solid #ff6b6b;
    border-radius: 50%;
    position: relative;
    animation: scaleIn 0.5s ease-out;
}

.checkmark::after {
    content: '';
    position: absolute;
    width: 25px;
    height: 50px;
    border: solid #ff6b6b;
    border-width: 0 3px 3px 0;
    transform: rotate(45deg);
    left: 20px;
    top: 10px;
    animation: checkmark 0.8s ease-out forwards;
    animation-delay: 0.3s;
    opacity: 0;
}

@keyframes scaleIn {
    0% {
        transform: scale(0);
    }
    50% {
        transform: scale(1.1);
    }
    100% {
        transform: scale(1);
    }
}

@keyframes checkmark {
    0% {
        stroke-dasharray: 60;
        stroke-dashoffset: 60;
        opacity: 1;
    }
    100% {
        stroke-dasharray: 60;
        stroke-dashoffset: 0;
        opacity: 1;
    }
}

/* CONFETTI ANIMATION */
.confetti {
    position: fixed;
    pointer-events: none;
    font-size: 2rem;
    z-index: 5;
}

@keyframes confettiFall {
    to {
        transform: translateY(100vh) rotate(360deg);
        opacity: 0;
    }
}

.confetti-piece {
    animation: confettiFall 3s ease-out forwards;
}

/* RESPONSIVE */
@media (max-width: 600px) {
    .success-card {
        padding: 30px 20px;
    }

    .success-title {
        font-size: 2rem;
    }

    .button-group {
        flex-direction: column;
    }

    .btn-primary-custom,
    .btn-secondary-custom {
        width: 100%;
    }

    .delivery-section {
        height: 150px;
    }
}
</style>

<div class="success-container">
    <!-- Background Animation Elements -->
    <div class="bg-element"></div>
    <div class="bg-element"></div>

    <!-- Success Card -->
    <div class="success-card">
        <!-- Checkmark Animation -->
        <div class="checkmark"></div>

        <!-- Delivery Boy Animation -->
        <div class="delivery-section">
            <div class="delivery-bike-container">
                <div class="bike-and-rider">
                    <div class="delivery-boy">🛵</div>
                    <div class="bike-frame">
                        <div class="wheel"></div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Success Message -->
        <h1 class="success-title">Order <span>Successful!</span></h1>
        <p class="success-subtitle">
            Your order has been confirmed! Our delivery partner is on the way to bring your fashion items.
        </p>

        <!-- Order Details -->
        <div class="order-details-box">
            <div class="order-detail-row">
                <span class="order-detail-label">Order ID:</span>
                <span class="order-detail-value">#<%= request.getAttribute("orderId") != null ? request.getAttribute("orderId") : "ORD-2026" %></span>
            </div>
            <div class="order-detail-row">
                <span class="order-detail-label">Total Amount:</span>
                <span class="order-detail-value">$<%= request.getAttribute("totalAmount") != null ? request.getAttribute("totalAmount") : "0.00" %></span>
            </div>
            <div class="order-detail-row">
                <span class="order-detail-label">Delivery Address:</span>
                <span class="order-detail-value"><%= request.getAttribute("address") != null ? request.getAttribute("address") : "Provided" %></span>
            </div>
            <div class="order-detail-row">
                <span class="order-detail-label">Estimated Delivery:</span>
                <span class="order-detail-value">3-5 Days</span>
            </div>
        </div>

        <!-- Action Buttons -->
        <div class="button-group">
            <a href="orders" class="btn-primary-custom">
                <i class="fas fa-box"></i> Track Order
            </a>
            <a href="products" class="btn-secondary-custom">
                <i class="fas fa-shopping-bag"></i> Shop More
            </a>
        </div>
    </div>
</div>

<script>
// Confetti Animation
function createConfetti() {
    const confettiPieces = ['🎉', '🎊', '⭐', '✨', '🎁'];
    const container = document.querySelector('.success-container');
    
    for (let i = 0; i < 30; i++) {
        const confetti = document.createElement('div');
        confetti.className = 'confetti confetti-piece';
        confetti.textContent = confettiPieces[Math.floor(Math.random() * confettiPieces.length)];
        confetti.style.left = Math.random() * 100 + '%';
        confetti.style.animationDelay = Math.random() * 0.5 + 's';
        container.appendChild(confetti);
        
        setTimeout(() => confetti.remove(), 3000);
    }
}

// Trigger confetti on page load
window.addEventListener('load', () => {
    createConfetti();
    
    // Optional: Create confetti every 5 seconds
    // setInterval(createConfetti, 5000);
});
</script>

<%@ include file="partials/footer.jsp" %>
</body>
</html>
