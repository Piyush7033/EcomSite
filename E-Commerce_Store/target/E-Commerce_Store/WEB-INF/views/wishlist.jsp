<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
<title>My Wishlist</title>

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    margin: 0;
    background: linear-gradient(135deg, #f5f7fa, #c3cfe2);
}

/* CONTAINER */
.container {
    width: 90%;
    margin: auto;
    padding: 20px;
}

/* TITLE */
.title {
    text-align: center;
    color: #e91e63;
    font-size: 36px;
    margin-bottom: 15px;
    font-weight: bold;
}

/* BACK BUTTON */
.back-btn {
    display: inline-block;
    margin-bottom: 20px;
    text-decoration: none;
    background: #2196f3;
    color: white;
    padding: 10px 15px;
    border-radius: 8px;
    transition: 0.3s;
}

.back-btn:hover {
    background: #0b7dda;
    transform: scale(1.05);
}

/* GRID */
.wishlist-container {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
    gap: 20px;
}

/* CARD */
.card {
    background: white;
    padding: 18px;
    border-radius: 15px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.1);
    transition: 0.3s;
    text-align: center;
}

.card:hover {
    transform: translateY(-6px);
}

/* PRODUCT */
.product-name {
    font-size: 18px;
    color: #333;
    margin: 10px 0;
}

.price {
    color: #4caf50;
    font-size: 18px;
    font-weight: bold;
}

/* BUTTON */
.remove-btn {
    display: inline-block;
    margin-top: 12px;
    text-decoration: none;
    background: #f44336;
    color: white;
    padding: 8px 12px;
    border-radius: 8px;
    transition: 0.3s;
    font-size: 14px;
}

.remove-btn:hover {
    background: #d32f2f;
    transform: scale(1.05);
}

/* EMPTY STATE */
.empty {
    text-align: center;
    color: #555;
    font-size: 18px;
    margin-top: 40px;
}

/* ALERT FIX */
.alert-box {
    display: none;
}

/* RESPONSIVE */
@media (max-width: 600px) {
    .title {
        font-size: 28px;
    }
}
</style>
</head>

<body>

<div class="container">

    <h2 class="title">❤️ My Wishlist</h2>

    <a href="${pageContext.request.contextPath}/" class="back-btn">
        ⬅ Back to Home
    </a>

    <!-- EMPTY CHECK -->
    <c:if test="${empty wishlist}">
        <p class="empty">Your wishlist is empty 😢</p>
    </c:if>

    <!-- GRID -->
    <div class="wishlist-container">

        <c:forEach var="w" items="${wishlist}">

            <div class="card">

                <!-- PRODUCT NAME -->
                <c:if test="${not empty w.product}">
                    <h3 class="product-name">${w.product.name}</h3>
                    <p class="price">₹ ${w.product.price}</p>
                </c:if>

                <!-- REMOVE -->
                <a href="${pageContext.request.contextPath}/wishlist/remove/${w.id}"
                   class="remove-btn"
                   onclick="return confirm('Remove this item from wishlist?');">
                    ❌ Remove
                </a>

            </div>

        </c:forEach>

    </div>

</div>

<!-- ALERT MESSAGE -->
<c:if test="${not empty msg}">
    <script>
        alert("${msg}");
    </script>
</c:if>

</body>
</html>