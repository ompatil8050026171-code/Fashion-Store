<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="partials/header.jsp" %>

<style>
.orders-section {
    padding: 60px 0;
    background: #f8f9fa;
}
.orders-container {
    max-width: 1000px;
    margin: 0 auto;
}
.orders-title {
    text-align: center;
    margin-bottom: 50px;
    font-weight: 700;
    color: #333;
}
.order-card {
    background: white;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    padding: 30px;
    margin-bottom: 20px;
    transition: all 0.3s ease;
}
.order-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
}
.order-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 20px;
}
.order-number {
    font-size: 1.2rem;
    font-weight: 600;
    color: #333;
}
.status {
    padding: 8px 16px;
    border-radius: 20px;
    color: white;
    font-weight: 600;
    text-transform: uppercase;
    font-size: 0.8rem;
}
.status.pending { background: linear-gradient(45deg, #ffa726, #fb8c00); }
.status.confirmed { background: linear-gradient(45deg, #66bb6a, #43a047); }
.status.delivered { background: linear-gradient(45deg, #42a5f5, #1976d2); }
.status.cancelled { background: linear-gradient(45deg, #ef5350, #d32f2f); }
.order-total {
    font-size: 1.5rem;
    font-weight: 700;
    color: #ff6b6b;
    margin-bottom: 15px;
}
.order-date {
    color: #666;
    font-size: 0.9rem;
}
.no-orders {
    text-align: center;
    padding: 100px 0;
    color: #666;
}
.no-orders h3 {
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

<div class="orders-section">
    <div class="container orders-container">
        <h1 class="orders-title">My Orders</h1>

        <c:choose>
            <c:when test="${not empty orders}">
                <c:forEach var="o" items="${orders}">
                    <div class="order-card">
                        <div class="order-header">
                            <span class="order-number">Order #${o.orderNumber}</span>
                            <span class="status ${o.orderStatus.toLowerCase()}">
                                ${o.orderStatus}
                            </span>
                        </div>
                        <p class="order-total">Total: &#8377; ${o.totalAmount}</p>
                        <p class="order-date">Ordered on: ${o.orderDate}</p>
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div class="no-orders">
                    <h3>No orders found</h3>
                    <p>You haven't placed any orders yet. Start shopping!</p>
                    <a href="products" class="btn-shop">Shop Now</a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>