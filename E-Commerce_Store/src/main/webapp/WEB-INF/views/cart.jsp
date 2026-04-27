<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Cart</title>
    <meta charset="UTF-8">

<style>
/* (your CSS remains same, no changes needed) */
body {
    font-family: 'Segoe UI', sans-serif;
    margin: 0;
    background: linear-gradient(to right, #eef2f3, #dbe9f4);
}

.container {
    width: 90%;
    margin: 30px auto;
}

h2 {
    text-align: center;
    color: #333;
    margin-bottom: 20px;
}

.card {
    background: white;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
}

table {
    width: 100%;
    border-collapse: collapse;
    border-radius: 10px;
    overflow: hidden;
}

th {
    background: linear-gradient(to right, #007bff, #00bcd4);
    color: white;
    padding: 14px;
}

td {
    padding: 12px;
    text-align: center;
    border-bottom: 1px solid #eee;
}

tr:hover {
    background: #f1f7ff;
}

.remove-btn {
    background: #dc3545;
    color: white;
    padding: 6px 10px;
    border-radius: 6px;
    text-decoration: none;
}

.total-box {
    margin-top: 20px;
    padding: 15px;
    text-align: right;
    font-size: 22px;
    font-weight: bold;
    background: #f8f9fa;
    border-radius: 8px;
    border: 1px solid #ddd;
}

.btn-group {
    margin-top: 25px;
    display: flex;
    justify-content: space-between;
}

.btn {
    padding: 12px 18px;
    border-radius: 8px;
    color: white;
    text-decoration: none;
    font-weight: 600;
}

.shop-btn {
    background: linear-gradient(to right, #007bff, #00bcd4);
}

.checkout-btn {
    background: linear-gradient(to right, #28a745, #20c997);
}

.qty-btn {
    padding: 4px 10px;
    color: white;
    border-radius: 5px;
    text-decoration: none;
    font-weight: bold;
}

.minus { background: #dc3545; }
.plus { background: #28a745; }

.qty-box {
    background: #17a2b8;
    color: white;
    padding: 5px 10px;
    border-radius: 5px;
}
</style>
</head>

<body>

<div class="container">

    <h2>🛒 Your Shopping Cart</h2>

    <div class="card">

        <!-- EMPTY -->
        <c:if test="${empty cart}">
            <div class="empty">😔 Your cart is empty</div>
        </c:if>

        <!-- DATA -->
        <c:if test="${not empty cart}">

            <table>
                <tr>
                    <th>Product</th>
                    <th>Price</th>
                    <th>Qty</th>
                    <th>Total</th>
                    <th>Action</th>
                </tr>

                <c:forEach var="c" items="${cart}">
                    <tr>

                        <td>${c.product.name}</td>
                        <td>&#8377; ${c.product.price}</td>

                        <!-- ✅ UPDATED QTY SECTION -->
                        <td>
                            <div style="display:flex; justify-content:center; gap:8px; align-items:center;">

                                <!-- 🔥 CONDITIONAL MINUS -->
                                <c:choose>
                                    <c:when test="${c.quantity > 1}">
                                        <a href="${pageContext.request.contextPath}/cart/decrement/${c.product.id}"
                                           class="qty-btn minus">-</a>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="qty-btn minus" style="background:gray; cursor:not-allowed;">
                                            -
                                        </span>
                                    </c:otherwise>
                                </c:choose>

                                <!-- QTY -->
                                <span class="qty-box">${c.quantity}</span>

                                <!-- PLUS -->
                                <a href="${pageContext.request.contextPath}/cart/increment/${c.product.id}"
                                   class="qty-btn plus">+</a>

                            </div>
                        </td>

                        <td>&#8377; ${c.quantity * c.product.price}</td>

                        <td>
                            <a href="${pageContext.request.contextPath}/cart/remove/${c.product.id}"
                               class="remove-btn"
                               onclick="return confirm('Remove item from cart?');">
                                Remove
                            </a>
                        </td>

                    </tr>
                </c:forEach>

            </table>

            <div class="total-box">
                Total Amount: &#8377; ${total}
            </div>

        </c:if>

        <div class="btn-group">
            <a href="${pageContext.request.contextPath}/" class="btn shop-btn">
                ⬅ Continue Shopping
            </a>

            <c:if test="${not empty cart}">
                <a href="${pageContext.request.contextPath}/checkout" class="btn checkout-btn">
                    Proceed to Checkout ➜
                </a>
            </c:if>
        </div>

    </div>

</div>

</body>
</html>