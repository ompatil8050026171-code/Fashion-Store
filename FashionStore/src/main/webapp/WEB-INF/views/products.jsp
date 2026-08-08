<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="partials/header.jsp" %>

<style>
.product-grid {
    padding: 60px 20px;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.page-title {
    text-align: center;
    margin-bottom: 30px;
    font-weight: 700;
    color: white;
    font-size: 2.5rem;
}

/* FILTER */
.filter-bar {
    text-align: center;
    margin-bottom: 40px;
}
.filter-btn {
    padding: 10px 20px;
    border-radius: 25px;
    margin: 5px;
    font-weight: 600;
    background: rgba(255,255,255,0.2);
    color: white;
    text-decoration: none;
}

/* GRID */
.row {
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
}

/* CARD FIXED */
.product-card {
    width: 100%;
    max-width: 320px;
    height: 420px; /* ✅ SAME HEIGHT */
    background: rgba(255,255,255,0.95);
    border-radius: 20px;
    overflow: hidden;
    box-shadow: 0 10px 35px rgba(0,0,0,0.2);
    display: flex;
    flex-direction: column;
    justify-content: space-between;
}

/* IMAGE FIXED */
.product-card img {
    width: 100%;
    height: 220px; /* ✅ FIXED IMAGE SIZE */
    object-fit: cover; /* ✅ NO DISTORTION */
}

/* BODY */
.card-body {
    padding: 20px;
    text-align: center;
}

.price {
    color: #ff6b6b;
    font-weight: bold;
}

.btn-custom {
    background: linear-gradient(45deg, #ff6b6b, #4ecdc4);
    border: none;
    color: white;
    padding: 10px 25px;
    border-radius: 25px;
    text-decoration: none;
}
</style>

<div class="product-grid">
<div class="container">

<h1 class="page-title">Our Products</h1>

<div class="filter-bar">
<a href="products?category=all" class="filter-btn">All</a>
<a href="products?category=men" class="filter-btn">Men</a>
<a href="products?category=women" class="filter-btn">Women</a>
<a href="products?category=kids" class="filter-btn">Kids</a>
<a href="products?category=accessories" class="filter-btn">Accessories</a>
</div>

<div class="row">

<c:forEach var="p" items="${products}">
<div class="col-lg-4 col-md-6 mb-4 d-flex justify-content-center">

<div class="product-card">

<!-- ✅ DB IMAGE -->
<img src="${pageContext.request.contextPath}/${p.mainImage}" 
     alt="${p.name}">

<div class="card-body">
<h5>${p.name}</h5>
<p class="price">₹ ${p.basePrice}</p>

<a href="product-details?id=${p.id}" class="btn-custom">
View Details
</a>

</div>

</div>
</div>
</c:forEach>

</div>

</div>
</div>

<%@ include file="partials/footer.jsp" %>