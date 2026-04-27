<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
<title>Product Store</title>

<style>

body {
    margin: 0;
    font-family: Arial;
    background: #f1f3f6;
}

/* NAVBAR */
.navbar {
    background: #2874f0;
    padding: 12px 20px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    color: white;
}

.navbar a {
    color: white;
    text-decoration: none;
    margin-left: 15px;
    font-weight: bold;
}

/* LAYOUT */
.container {
    display: flex;
    padding: 20px;
}

/* SIDEBAR */
.sidebar {
    width: 240px;
    background: white;
    padding: 15px;
    border-radius: 8px;
    height: fit-content;
}

.sidebar h4 {
    margin: 10px 0 5px;
}

.sidebar select,
.sidebar input {
    width: 100%;
    padding: 8px;
    margin-bottom: 10px;
    border-radius: 5px;
    border: 1px solid #ccc;
}

.filter-btn {
    width: 100%;
    padding: 10px;
    background: #2874f0;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}

/* PRODUCTS */
.products {
    flex: 1;
    margin-left: 20px;
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
    gap: 15px;
}

/* CARD */
.card {
    background: white;
    border-radius: 10px;
    padding: 10px;
    text-align: center;
    transition: 0.3s;
}

.card:hover {
    transform: scale(1.03);
}

.card img {
    width: 100%;
    height: 150px;
    object-fit: cover;
    border-radius: 8px;
}

.price {
    color: green;
    font-weight: bold;
}

.category {
    font-size: 12px;
    color: gray;
}

/* BUTTONS */
.btn {
    padding: 5px 8px;
    margin: 3px;
    border-radius: 5px;
    font-size: 12px;
    text-decoration: none;
    display: inline-block;
}

.cart { background: #17a2b8; color: white; }
.wish { background: #ff3f6c; color: white; }

.product-link {
    text-decoration: none;
    color: inherit;
}

</style>
</head>

<body>

<!-- NAVBAR -->
<div class="navbar">

    <div><b>MyStore</b></div>

    <div>
        <a href="${pageContext.request.contextPath}/">Home</a>
        <a href="${pageContext.request.contextPath}/cart">Cart</a>
        <a href="${pageContext.request.contextPath}/wishlist">Wishlist</a>

        <c:if test="${empty sessionScope.customer}">
            <a href="${pageContext.request.contextPath}/login">Login</a>
        </c:if>

        <c:if test="${not empty sessionScope.customer}">
            <span style="margin-left:10px;">Hi, ${sessionScope.customer.name}</span>
            <a href="${pageContext.request.contextPath}/logout">Logout</a>
        </c:if>
    </div>

</div>

<!-- MAIN -->
<div class="container">

    <!-- FILTER -->
    <div class="sidebar">

        <form action="${pageContext.request.contextPath}/" method="get">

            <h4>Category</h4>
            <select name="category">
                <option value="">All</option>
                <option value="Phone" <c:if test="${param.category=='Phone'}">selected</c:if>>Phone</option>
                <option value="Laptop" <c:if test="${param.category=='Laptop'}">selected</c:if>>Laptop</option>
            </select>

            <h4>Min Price</h4>
            <input type="number" name="minPrice" value="${param.minPrice}">

            <h4>Max Price</h4>
            <input type="number" name="maxPrice" value="${param.maxPrice}">

            <h4>Sort</h4>
            <select name="sort">
                <option value="">Default</option>
                <option value="lowHigh">Low → High</option>
                <option value="highLow">High → Low</option>
                <option value="nameAZ">A → Z</option>
            </select>

            <button type="submit" class="filter-btn">Apply Filters</button>

        </form>

    </div>

    <!-- PRODUCTS -->
    <div class="products">

        <c:forEach var="p" items="${products}">

            <div class="card">

                <!-- CLICKABLE PRODUCT (NEW) -->
                <a class="product-link"
                   href="${pageContext.request.contextPath}/product/${p.id}">

                    <!-- IMAGE -->
                    <c:choose>
                        <c:when test="${not empty p.imagePath}">
                            <img src="${pageContext.request.contextPath}/resources/uploads/${p.imagePath}">
                        </c:when>
                        <c:otherwise>
                            <img src="https://via.placeholder.com/200x150">
                        </c:otherwise>
                    </c:choose>

                    <h4>${p.name}</h4>

                    <div class="price">₹ ${p.price}</div>

                    <div class="category">${p.category}</div>

                </a>

                <!-- BUTTONS -->
                <div>

                    <a class="btn cart"
                       href="${pageContext.request.contextPath}/cart/add/${p.id}">
                       Cart
                    </a>

                    <a class="btn wish"
                       href="${pageContext.request.contextPath}/wishlist/add/${p.id}">
                       Wishlist
                    </a>

                </div>

            </div>

        </c:forEach>

    </div>

</div>

<!-- ALERTS -->
<c:if test="${not empty success}">
    <script>alert("${success}");</script>
</c:if>

<c:if test="${not empty error}">
    <script>alert("${error}");</script>
</c:if>

</body>
</html>



