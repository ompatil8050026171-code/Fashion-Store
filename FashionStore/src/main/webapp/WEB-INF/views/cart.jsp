<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="partials/header.jsp" %>

<style>
.cart-section {
    min-height: 100vh;
    padding: 60px 20px;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.cart-container {
    max-width: 1000px;
    margin: 0 auto;
}

.cart-title {
    text-align: center;
    margin-bottom: 50px;
    font-weight: 700;
    color: white;
    font-size: 2.5rem;
    text-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
}

.cart-item {
    background: rgba(255, 255, 255, 0.95);
    backdrop-filter: blur(20px);
    border-radius: 20px;
    box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
    padding: 30px;
    margin-bottom: 20px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    transition: all 0.3s ease;
    animation: slideInUp 0.6s ease-out forwards;
    opacity: 0;
}

@keyframes slideInUp {
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.cart-item:nth-child(1) { animation-delay: 0.1s; }
.cart-item:nth-child(2) { animation-delay: 0.2s; }
.cart-item:nth-child(3) { animation-delay: 0.3s; }
.cart-item:nth-child(4) { animation-delay: 0.4s; }

.cart-item:hover {
    transform: translateY(-8px);
    box-shadow: 0 20px 50px rgba(0, 0, 0, 0.25);
}

.item-left h3 {
    font-weight: 700;
    color: #333;
    margin-bottom: 12px;
    font-size: 1.2rem;
}

.item-left p {
    margin: 8px 0;
    color: #666;
    font-weight: 500;
}

.item-right {
    text-align: right;
    display: flex;
    flex-direction: column;
    align-items: flex-end;
    gap: 15px;
}

.item-price {
    font-size: 1.6rem;
    font-weight: 700;
    background: linear-gradient(45deg, #ff6b6b, #4ecdc4);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
}

.btn-remove {
    background: linear-gradient(45deg, #ff4757, #ff3838);
    border: none;
    color: white;
    padding: 10px 24px;
    border-radius: 20px;
    font-weight: 600;
    text-decoration: none;
    transition: all 0.3s ease;
    cursor: pointer;
    box-shadow: 0 5px 15px rgba(255, 71, 87, 0.2);
    font-size: 0.9rem;
}

.btn-remove:hover {
    background: linear-gradient(45deg, #ff3838, #ff4757);
    transform: translateY(-2px);
    color: white;
    box-shadow: 0 8px 20px rgba(255, 71, 87, 0.3);
}

.total-box {
    background: rgba(255, 255, 255, 0.95);
    backdrop-filter: blur(20px);
    border-radius: 20px;
    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.2);
    padding: 40px;
    text-align: center;
    margin-top: 40px;
    animation: slideInUp 0.6s ease-out 0.5s both;
}

.total-box span:first-child {
    font-size: 1.3rem;
    font-weight: 600;
    color: #333;
    display: block;
    margin-bottom: 15px;
}

.total-box span:last-child {
    font-size: 2.5rem;
    font-weight: 700;
    background: linear-gradient(45deg, #ff6b6b, #4ecdc4);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
}

.empty-cart {
    text-align: center;
    padding: 100px 20px;
    color: white;
}

.empty-cart h3 {
    font-size: 2.2rem;
    margin-bottom: 20px;
    text-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
}

.empty-cart p {
    font-size: 1.1rem;
    opacity: 0.9;
    margin-bottom: 30px;
}

.btn-shop {
    background: linear-gradient(45deg, #ff6b6b, #4ecdc4);
    border: none;
    color: white;
    padding: 15px 40px;
    border-radius: 30px;
    font-weight: 600;
    text-decoration: none;
    display: inline-block;
    margin-top: 20px;
    transition: all 0.3s ease;
    cursor: pointer;
    font-size: 1rem;
    box-shadow: 0 10px 30px rgba(255, 107, 107, 0.3);
}

.btn-shop:hover {
    background: linear-gradient(45deg, #4ecdc4, #ff6b6b);
    transform: scale(1.05);
    color: white;
    box-shadow: 0 15px 40px rgba(255, 107, 107, 0.4);
}

.checkout-button-container {
    text-align: center;
    margin-top: 40px;
}

.btn-checkout-cart {
    background: linear-gradient(45deg, #ff6b6b, #4ecdc4);
    border: none;
    color: white;
    padding: 16px 50px;
    border-radius: 30px;
    font-weight: 700;
    font-size: 1.1rem;
    cursor: pointer;
    transition: all 0.3s ease;
    text-decoration: none;
    display: inline-block;
    text-transform: uppercase;
    letter-spacing: 1px;
    box-shadow: 0 10px 30px rgba(255, 107, 107, 0.3);
}

.btn-checkout-cart:hover {
    background: linear-gradient(45deg, #4ecdc4, #ff6b6b);
    transform: translateY(-3px);
    box-shadow: 0 15px 40px rgba(255, 107, 107, 0.4);
}

@media (max-width: 600px) {
    .cart-title {
        font-size: 1.8rem;
    }

    .cart-item {
        flex-direction: column;
        align-items: flex-start;
        gap: 20px;
    }

    .item-right {
        align-items: flex-start;
        width: 100%;
    }

    .item-price {
        font-size: 1.4rem;
    }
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

                <!-- ✅ PLACE ORDER BUTTON -->
                <div class="checkout-button-container">
                    <form action="orders" method="post" style="display: inline;">
                        <button type="submit" class="btn-checkout-cart">
                            <i class="fas fa-lock me-2"></i>Proceed to Checkout
                        </button>
                    </form>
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