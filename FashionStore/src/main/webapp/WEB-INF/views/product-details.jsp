<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="partials/header.jsp" %>

<style>
/* SAME UI - NO CHANGE */
.product-detail {
    min-height: 100vh;
    padding: 60px 20px;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    display: flex;
    align-items: center;
}
.product-card {
    background: rgba(255, 255, 255, 0.95);
    backdrop-filter: blur(20px);
    border-radius: 30px;
    overflow: hidden;
    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
    max-width: 1000px;
    margin: 0 auto;
    width: 100%;
}
.product-image {
    width: 100%;
    height: 500px;
    object-fit: cover;
}
.product-info {
    padding: 50px;
}
.product-title {
    font-size: 2.5rem;
    font-weight: 700;
}
.product-price {
    font-size: 2rem;
    color: #ff6b6b;
}
.btn-add-cart {
    background: linear-gradient(45deg, #ff6b6b, #4ecdc4);
    color: white;
    padding: 15px;
    border-radius: 25px;
    width: 100%;
}
</style>

<div class="product-detail">
<div class="container">
<div class="product-card">
<div class="row g-0">

<!-- ✅ FIXED IMAGE (ONLY DB) -->
<div class="col-md-6">
    <img src="${pageContext.request.contextPath}/${product.mainImage}" 
         class="product-image" 
         alt="${product.name}">
</div>

<!-- DETAILS -->
<div class="col-md-6">
<div class="product-info">

<h1 class="product-title">${product.name}</h1>
<p class="product-price">₹ ${product.basePrice}</p>

<form action="add-to-cart" method="post">

<input type="hidden" name="productId" value="${product.id}">

<label class="fw-bold">Select Size</label>

<select name="variantId" class="form-select" required>
    <option value="">-- Select Size --</option>

    <c:forEach var="v" items="${variants}">
        <option value="${v.id}">
            ${v.size} - ₹ ${v.price}
        </option>
    </c:forEach>
</select>

<c:if test="${empty variants}">
    <p style="color:red;">No sizes available</p>
</c:if>

<label class="fw-bold">Quantity</label>
<input type="number" name="quantity" value="1" min="1" class="form-control">

<button type="submit" class="btn-add-cart">
    🛒 Add to Cart
</button>

</form>

</div>
</div>

</div>
</div>
</div>
</div>