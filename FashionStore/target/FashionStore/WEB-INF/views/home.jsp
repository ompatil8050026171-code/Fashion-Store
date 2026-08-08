<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ include file="partials/header.jsp" %>

<style>
.hero-section {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    padding: 100px 0;
    text-align: center;
    margin-top: -20px;
}
.hero-section h1 {
    font-size: 3.5rem;
    font-weight: 700;
    margin-bottom: 1rem;
    text-shadow: 0 2px 4px rgba(0, 0, 0, 0.3);
}
.hero-section p {
    font-size: 1.2rem;
    margin-bottom: 2rem;
    opacity: 0.9;
}
.product-grid {
    padding: 60px 0;
    background: #f8f9fa;
}
.product-card {
    background: white;
    border: none;
    border-radius: 15px;
    overflow: hidden;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    transition: all 0.3s ease;
    margin-bottom: 30px;
}
.product-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
}
.product-card img {
    width: 100%;
    height: 250px;
    object-fit: cover;
    transition: transform 0.3s ease;
}
.product-card:hover img {
    transform: scale(1.05);
}
.product-card .card-body {
    padding: 20px;
}
.product-card .card-title {
    font-weight: 600;
    color: #333;
    margin-bottom: 10px;
}
.product-card .price {
    font-size: 1.5rem;
    font-weight: 700;
    color: #ff6b6b;
    margin-bottom: 15px;
}
.btn-custom {
    background: linear-gradient(45deg, #ff6b6b, #4ecdc4);
    border: none;
    color: white;
    padding: 10px 25px;
    border-radius: 25px;
    font-weight: 600;
    text-decoration: none;
    transition: all 0.3s ease;
}
.btn-custom:hover {
    background: linear-gradient(45deg, #4ecdc4, #ff6b6b);
    color: white;
    transform: scale(1.05);
}
</style>

<div class="hero-section">
    <div class="container">
        <h1>Welcome to Fashion Store</h1>
        <p>Discover the latest trends in fashion. Shop now and elevate your style!</p>
        <a href="products" class="btn-custom">Shop Now</a>
    </div>
</div>

<div class="product-grid">
    <div class="container">
        <h2 class="text-center mb-5" style="font-weight: 700; color: #333;">Featured Products</h2>
        <div class="row">
            <c:forEach var="p" items="${products}">
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="card product-card">
                        <c:set var="imageUrl">
                            <c:choose>
                                <c:when test="${fn:containsIgnoreCase(p.name, 'jeans')}">https://images.unsplash.com/photo-1542272604-787c3835535d?w=300&h=200&fit=crop</c:when>
                                <c:when test="${fn:containsIgnoreCase(p.name, 'pant')}">https://images.unsplash.com/photo-1506629905607-0b5b1b2e6b6b?w=300&h=200&fit=crop</c:when>
                                <c:when test="${fn:containsIgnoreCase(p.name, 'watch')}">https://images.unsplash.com/photo-1524592094714-0f0654e20314?w=300&h=200&fit=crop</c:when>
                                <c:when test="${fn:containsIgnoreCase(p.name, 'shirt')}">https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=300&h=200&fit=crop</c:when>
                                <c:when test="${fn:containsIgnoreCase(p.name, 'dress')}">https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=300&h=200&fit=crop</c:when>
                                <c:otherwise>https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=300&h=200&fit=crop</c:otherwise>
                            </c:choose>
                        </c:set>
                        <img src="${imageUrl}" class="card-img-top" alt="${p.name}">
                        <div class="card-body text-center">
                            <h5 class="card-title">${p.name}</h5>
                            <p class="price">&#8377; ${p.basePrice}</p>
                            <a href="product-details?id=${p.id}" class="btn-custom">View Details</a>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>