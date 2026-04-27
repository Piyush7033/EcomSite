<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
<title>Product Details</title>

<style>

body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background: linear-gradient(135deg, #e3f2fd, #f1f3f6);
    margin: 0;
}

.container {
    display: flex;
    padding: 40px;
    gap: 25px;
}

.image {
    width: 40%;
    background: white;
    padding: 20px;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.1);
    transition: 0.3s;
}

.image:hover {
    transform: scale(1.02);
}

.image img {
    width: 100%;
    border-radius: 10px;
}

.details {
    width: 60%;
    background: white;
    padding: 25px;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.1);
}

.details h2 {
    font-size: 28px;
    margin-bottom: 10px;
    color: #222;
}

.price {
    color: #28a745;
    font-size: 24px;
    font-weight: bold;
    margin: 10px 0;
}

.details p {
    color: #555;
    line-height: 1.5;
}

.btn {
    padding: 12px 18px;
    margin: 8px 8px 0 0;
    border: none;
    cursor: pointer;
    border-radius: 8px;
    font-weight: bold;
    text-decoration: none;
    display: inline-block;
    transition: all 0.3s ease;
}

.cart {
    background: linear-gradient(45deg, #17a2b8, #0dcaf0);
    color: white;
}

.wish {
    background: linear-gradient(45deg, #ff3f6c, #ff6b81);
    color: white;
}

.buy {
    background: linear-gradient(45deg, #28a745, #5cd85a);
    color: white;
}


.home {
    background: linear-gradient(45deg, #6c757d, #495057);
    color: white;
    margin-top: 20px;
}


.btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 6px 15px rgba(0,0,0,0.2);
    opacity: 0.95;
}

</style>
</head>

<body>

<div class="container">

    <div class="image">
        <img src="${pageContext.request.contextPath}/resources/uploads/${product.imagePath}">
    </div>

    <div class="details">

        <h2>${product.name}</h2>

        <div class="price">₹ ${product.price}</div>

        <p><b>Category:</b> ${product.category}</p>

        <!-- ⭐ DESCRIPTION PART (YOUR MAIN ISSUE FIXED) -->
        <p><b>Description:</b></p>
        <p>${product.description}</p>

        <br>

        <a class="btn cart" href="${pageContext.request.contextPath}/cart/add/${product.id}">
            Add to Cart
        </a>

        <a class="btn wish" href="${pageContext.request.contextPath}/wishlist/add/${product.id}">
            Wishlist
        </a>

       <a class="btn buy" href="${pageContext.request.contextPath}/buy-now/${product.id}">
           Buy Now
       </a>

        <a class="btn home" href="${pageContext.request.contextPath}/">
            ⬅ Back to Home
        </a>

    </div>

</div>

</body>
</html>