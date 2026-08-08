<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="partials/header.jsp" %>

<style>
.product-detail {
    padding: 60px 0;
    background: #f8f9fa;
}
.product-card {
    background: white;
    border: none;
    border-radius: 20px;
    overflow: hidden;
    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
    max-width: 800px;
    margin: 0 auto;
}
.product-image {
    width: 100%;
    height: 400px;
    object-fit: cover;
}
.product-info {
    padding: 40px;
}
.product-title {
    font-size: 2.5rem;
    font-weight: 700;
    color: #333;
    margin-bottom: 20px;
}
.product-price {
    font-size: 2rem;
    font-weight: 700;
    color: #ff6b6b;
    margin-bottom: 30px;
}
.form-select {
    border: 2px solid #e9ecef;
    border-radius: 10px;
    padding: 12px;
    font-size: 1rem;
    margin-bottom: 20px;
}
.form-control {
    border: 2px solid #e9ecef;
    border-radius: 10px;
    padding: 12px;
    font-size: 1rem;
    margin-bottom: 20px;
}
.btn-add-cart {
    background: linear-gradient(45deg, #ff6b6b, #4ecdc4);
    border: none;
    color: white;
    padding: 15px 40px;
    border-radius: 30px;
    font-weight: 600;
    font-size: 1.1rem;
    transition: all 0.3s ease;
    width: 100%;
}
.btn-add-cart:hover {
    background: linear-gradient(45deg, #4ecdc4, #ff6b6b);
    transform: scale(1.05);
    color: white;
}
</style>

<div class="product-detail">
    <div class="container">
        <div class="product-card">
            <div class="row g-0">
                <div class="col-md-6">
                    <c:set var="imageUrl">
                        <c:choose>
                            <c:when test="${fn:containsIgnoreCase(product.name, 'jeans')}">https://images.unsplash.com/photo-1542272604-787c3835535d?w=400&h=250&fit=crop</c:when>
                            <c:when test="${fn:containsIgnoreCase(product.name, 'pant')}">https://images.unsplash.com/photo-1506629905607-0b5b1b2e6b6b?w=400&h=250&fit=crop</c:when>
                            <c:when test="${fn:containsIgnoreCase(product.name, 'watch')}">https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=400&h=250&fit=crop</c:when>
                            <c:when test="${fn:containsIgnoreCase(product.name, 'shirt')}">https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400&h=250&fit=crop</c:when>
                            <c:when test="${fn:containsIgnoreCase(product.name, 'dress')}">https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400&h=250&fit=crop</c:when>
                            <c:otherwise>https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=400&h=250&fit=crop</c:otherwise>
                        </c:choose>
                    </c:set>
                    <img src="${imageUrl}" class="product-image" alt="${product.name}">
                </div>
                <div class="col-md-6">
                    <div class="product-info">
                        <h1 class="product-title">${product.name}</h1>
                        <p class="product-price">&#8377; ${product.basePrice}</p>

                        <form action="add-to-cart">
                            <div class="mb-3">
                                <label for="variantSelect" class="form-label fw-bold">Select Size & Price</label>
                                <select class="form-select" id="variantSelect" name="variantId">
                                    <c:forEach var="v" items="${variants}">
                                        <option value="${v.id}">
                                            ${v.size} - &#8377; ${v.price}
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="mb-3">
                                <label for="quantityInput" class="form-label fw-bold">Quantity</label>
                                <input type="number" class="form-control" id="quantityInput" name="quantity" value="1" min="1">
                            </div>

                            <button type="submit" class="btn-add-cart">
                                <i class="fas fa-shopping-cart me-2"></i>Add to Cart
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>