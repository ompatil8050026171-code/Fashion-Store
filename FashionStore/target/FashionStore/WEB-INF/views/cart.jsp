<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="partials/header.jsp" %>

<style>
.cart-section {
    padding: 60px 0;
    background: #f8f9fa;
}
.cart-container {
    max-width: 1000px;
    margin: 0 auto;
}
.cart-title {
    text-align: center;
    margin-bottom: 50px;
    font-weight: 700;
    color: #333;
}
.cart-item {
    background: white;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    padding: 30px;
    margin-bottom: 20px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    transition: all 0.3s ease;
}
.cart-item:hover {
    transform: translateY(-5px);
    box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
}
.item-left h3 {
    font-weight: 600;
    color: #333;
    margin-bottom: 10px;
}
.item-left p {
    margin: 5px 0;
    color: #666;
}
.item-right {
    text-align: right;
}
.item-price {
    font-size: 1.5rem;
    font-weight: 700;
    color: #ff6b6b;
    margin-bottom: 15px;
}
.btn-remove {
    background: linear-gradient(45deg, #ff4757, #ff3838);
    border: none;
    color: white;
    padding: 8px 20px;
    border-radius: 20px;
    font-weight: 600;
    text-decoration: none;
    transition: all 0.3s ease;
}
.btn-remove:hover {
    background: linear-gradient(45deg, #ff3838, #ff4757);
    transform: scale(1.05);
    color: white;
}
.total-box {
    background: white;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    padding: 30px;
    text-align: center;
    margin-top: 40px;
}
.total-box span:first-child {
    font-size: 1.2rem;
    font-weight: 600;
    color: #333;
}
.total-box span:last-child {
    font-size: 2rem;
    font-weight: 700;
    color: #ff6b6b;
    margin-left: 20px;
}
.empty-cart {
    text-align: center;
    padding: 100px 0;
    color: #666;
}
.empty-cart h3 {
    font-size: 2rem;
    margin-bottom: 20px;
}
.btn-shop {
    background: linear-gradient(45deg, #ff6b6b, #4ecdc4);
    border: none;
    color: white;
    padding: 15px 30px;
    border-radius: 30px;
    font-weight: 600;
    text-decoration: none;
    display: inline-block;
    margin-top: 20px;
    transition: all 0.3s ease;
}
.btn-shop:hover {
    background: linear-gradient(45deg, #4ecdc4, #ff6b6b);
    transform: scale(1.05);
    color: white;
}
</style>

<div class="cart-section">
    <div class="container cart-container">
        <h1 class="cart-title">Your Shopping Cart</h1>

        <c:choose>
            <c:when test="${not empty cartItems}">
                <c:forEach var="item" items="${cartItems}">
                    <div class="cart-item">
                        <div class="item-left">
                            <h3>${item.name}</h3>
                            <p><strong>Size:</strong> ${item.size}</p>
                            <p><strong>Quantity:</strong> ${item.quantity}</p>
                        </div>
                        <div class="item-right">
                            <p class="item-price">&#8377; ${item.price * item.quantity}</p>
                            <a href="remove-from-cart?id=${item.id}" class="btn-remove">
                                <i class="fas fa-trash me-1"></i>Remove
                            </a>
                        </div>
                    </div>
                </c:forEach>

                <div class="total-box">
                    <span>Total Amount:</span>
                    <span>&#8377; ${totalAmount}</span>
                </div>

                <div class="text-center mt-4">
                    <a href="checkout" class="btn-shop">
                        <i class="fas fa-credit-card me-2"></i>Proceed to Checkout
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="empty-cart">
                    <h3>Your cart is empty 😔</h3>
                    <p>Start shopping to add items to your cart!</p>
                    <a href="products" class="btn-shop">Shop Now</a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>