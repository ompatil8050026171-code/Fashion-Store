<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="partials/header.jsp" %>

<style>
.orders-section {
    min-height: 100vh;
    padding: 60px 20px;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.orders-container {
    max-width: 900px;
    margin: 0 auto;
}

.orders-title {
    text-align: center;
    margin-bottom: 40px;
    font-weight: 700;
    color: white;
    font-size: 2.5rem;
}

.success-box {
    background: linear-gradient(45deg, #66bb6a, #43a047);
    color: white;
    padding: 20px 25px;
    border-radius: 50px;
    margin-bottom: 30px;
    text-align: center;
    font-weight: 600;
}

.order-card {
    background: rgba(255, 255, 255, 0.95);
    border-radius: 20px;
    padding: 30px;
    margin-bottom: 20px;
}

.order-header {
    display: flex;
    justify-content: space-between;
    margin-bottom: 20px;
}

.order-number {
    font-size: 1.3rem;
    font-weight: 700;
}

.status {
    padding: 8px 20px;
    border-radius: 25px;
    color: white;
    font-weight: 600;
}

.status.pending { background: orange; }
.status.confirmed { background: green; }
.status.delivered { background: blue; }
.status.cancelled { background: red; }

.order-total {
    font-size: 1.6rem;
    font-weight: 700;
}

.order-items {
    margin-top: 20px;
}

.order-item {
    display: flex;
    justify-content: space-between;
    padding: 10px 0;
}

.no-orders {
    text-align: center;
    color: white;
}
</style>

<div class="orders-section">
<div class="container orders-container">

<h1 class="orders-title">Your Order is Confirmed</h1>

<!-- ✅ SUCCESS BLOCK WITH VIDEO -->



       

        <div class="success-box" style="margin-top:20px;">
            🎉 Order placed successfully! Your delivery partner is on the way with your Fashion Items. 🚚
        </div>

    </div>



<!-- ORDERS -->
<c:if test="${not empty orders}">
    <c:forEach var="order" items="${orders}">

        <div class="order-card">

            <div class="order-header">
                <div>
                    <div class="order-number">Order #${order.id}</div>
                    <div>Ordered on: ${order.orderDate}</div>
                </div>

                <div class="status ${order.status}">
                    ${order.status}
                </div>
            </div>

            <div class="order-total">
                Total: ₹ ${order.totalAmount}
            </div>

            <div class="order-items">
                <c:forEach var="item" items="${order.items}">
                    <div class="order-item">
                        <span>${item.productName} x ${item.quantity}</span>
                        <span>₹ ${item.price}</span>
                    </div>
                </c:forEach>
            </div>

        </div>

    </c:forEach>
</c:if>

<!-- NO ORDERS -->
<c:if test="${empty orders && param.success != 'true'}">
    <div class="no-orders">
        <h3>No Orders Yet</h3>
        <p>Start shopping now!</p>
    </div>
</c:if>

</div>
</div>

<%@ include file="partials/footer.jsp" %>
</body>
</html>