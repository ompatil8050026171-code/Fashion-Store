<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="partials/header.jsp" %>

<style>
.checkout-section {
    padding: 60px 0;
    background: #f8f9fa;
}
.checkout-container {
    max-width: 600px;
    margin: 0 auto;
}
.checkout-title {
    text-align: center;
    margin-bottom: 50px;
    font-weight: 700;
    color: #333;
}
.checkout-card {
    background: white;
    border-radius: 20px;
    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
    padding: 40px;
}
.form-floating {
    margin-bottom: 20px;
}
.form-control {
    border: 2px solid #e9ecef;
    border-radius: 10px;
    padding: 12px 15px;
    font-size: 1rem;
}
.form-control:focus {
    border-color: #ff6b6b;
    box-shadow: 0 0 0 0.2rem rgba(255, 107, 107, 0.25);
}
.btn-checkout {
    background: linear-gradient(45deg, #ff6b6b, #4ecdc4);
    border: none;
    color: white;
    padding: 15px;
    border-radius: 30px;
    font-weight: 600;
    font-size: 1.1rem;
    width: 100%;
    transition: all 0.3s ease;
}
.btn-checkout:hover {
    background: linear-gradient(45deg, #4ecdc4, #ff6b6b);
    transform: scale(1.02);
    color: white;
}
</style>

<div class="checkout-section">
    <div class="container checkout-container">
        <h1 class="checkout-title">Checkout</h1>
        <div class="checkout-card">
            <form action="checkout" method="post">
                <div class="form-floating mb-3">
                    <input type="text" class="form-control" id="address" name="address" placeholder="Delivery Address" required>
                    <label for="address"><i class="fas fa-map-marker-alt me-2"></i>Delivery Address</label>
                </div>
                <div class="form-floating mb-3">
                    <input type="text" class="form-control" id="phone" name="phone" placeholder="Phone Number" required>
                    <label for="phone"><i class="fas fa-phone me-2"></i>Phone Number</label>
                </div>
                <button type="submit" class="btn-checkout">
                    <i class="fas fa-shopping-bag me-2"></i>Place Order
                </button>
            </form>
        </div>
    </div>
</div>

<%@ include file="partials/footer.jsp" %>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>