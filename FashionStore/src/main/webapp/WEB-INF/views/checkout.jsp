<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="partials/header.jsp" %>

<style>
.checkout-section {
    min-height: 100vh;
    padding: 60px 20px;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    display: flex;
    align-items: center;
}

.checkout-container {
    max-width: 600px;
    margin: 0 auto;
    width: 100%;
}

.checkout-title {
    text-align: center;
    margin-bottom: 50px;
    font-weight: 700;
    color: white;
    font-size: 2.5rem;
    text-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
}

.checkout-card {
    background: rgba(255, 255, 255, 0.95);
    backdrop-filter: blur(20px);
    border-radius: 30px;
    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
    padding: 50px 40px;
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

.form-floating {
    margin-bottom: 25px;
    position: relative;
}

.form-floating label {
    color: #666;
    font-weight: 500;
}

.form-control {
    border: 2px solid #e0e0e0;
    border-radius: 15px;
    padding: 16px 18px;
    font-size: 1rem;
    background: rgba(255, 255, 255, 0.9);
    transition: all 0.3s ease;
    font-family: 'Poppins', sans-serif;
}

.form-control:focus {
    border-color: #ff6b6b;
    box-shadow: 0 0 0 0.3rem rgba(255, 107, 107, 0.15);
    background: white;
    outline: none;
}

.form-control::placeholder {
    color: #999;
}

.btn-checkout {
    background: linear-gradient(45deg, #ff6b6b, #4ecdc4);
    border: none;
    color: white;
    padding: 16px;
    border-radius: 25px;
    font-weight: 600;
    font-size: 1.1rem;
    width: 100%;
    transition: all 0.3s ease;
    cursor: pointer;
    text-transform: uppercase;
    letter-spacing: 1px;
    font-family: 'Poppins', sans-serif;
    box-shadow: 0 10px 30px rgba(255, 107, 107, 0.3);
}

.btn-checkout:hover {
    background: linear-gradient(45deg, #4ecdc4, #ff6b6b);
    transform: translateY(-3px);
    color: white;
    box-shadow: 0 15px 40px rgba(255, 107, 107, 0.4);
}

.btn-checkout:active {
    transform: translateY(-1px);
}

.checkout-info {
    background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
    border-left: 4px solid #ff6b6b;
    padding: 20px;
    border-radius: 10px;
    margin-bottom: 30px;
    color: #333;
    font-size: 0.95rem;
}

.checkout-info i {
    color: #ff6b6b;
    margin-right: 10px;
}

@media (max-width: 600px) {
    .checkout-title {
        font-size: 1.8rem;
    }

    .checkout-card {
        padding: 30px 20px;
    }
}
</style>

<div class="checkout-section">
    <div class="container checkout-container">
        <h1 class="checkout-title">Complete Your Order</h1>
        <div class="checkout-card">
            <div class="checkout-info">
                <i class="fas fa-shipping-fast"></i>
                <strong>Fast & Secure Checkout</strong> - Your order will be delivered within 3-5 business days
            </div>
            <form action="checkout" method="post">
                <div class="form-floating mb-3">
                    <input type="text" class="form-control" id="address" name="address" placeholder="Delivery Address" required>
                    <label for="address"><i class="fas fa-map-marker-alt me-2"></i>Delivery Address</label>
                </div>
                <div class="form-floating mb-3">
                    <input type="text" class="form-control" id="phone" name="phone" placeholder="Phone Number" pattern="[0-9]{10}" required>
                    <label for="phone"><i class="fas fa-phone me-2"></i>Phone Number (10 digits)</label>
                </div>
                <button type="submit" class="btn-checkout">
                    <i class="fas fa-lock me-2"></i>Place Order Securely
                </button>
            </form>
        </div>
    </div>
</div>

<%@ include file="partials/footer.jsp" %>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>