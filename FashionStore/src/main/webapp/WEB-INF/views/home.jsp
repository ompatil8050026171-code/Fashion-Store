<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions"%>
<%@ include file="partials/header.jsp"%>

<style>
.hero-section {
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	color: white;
	padding: 120px 0;
	text-align: center;
	margin-top: -20px;
	min-height: 90vh;
	display: flex;
	align-items: center;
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

.btn-custom {
	background: linear-gradient(45deg, #ff6b6b, #4ecdc4);
	border: none;
	color: white;
	padding: 12px 30px;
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
		<p>Discover the latest trends in fashion. Shop now and elevate
			your style!</p>

		<!-- ONLY BUTTON -->
		<a href="products" class="btn-custom">Shop Now</a>
	</div>
</div>

<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>