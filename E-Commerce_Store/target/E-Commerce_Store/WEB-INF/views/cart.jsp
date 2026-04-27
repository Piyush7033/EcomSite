<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
<title>Cart</title>

<style>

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

/* CARD */
.card {
    background: white;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
}

/* TABLE */
table {
    width: 100%;
    border-collapse: collapse;
    overflow: hidden;
    border-radius: 10px;
}

th {
    background: linear-gradient(to right, #007bff, #00bcd4);
    color: white;
    padding: 14px;
    font-size: 14px;
}

td {
    padding: 12px;
    text-align: center;
    border-bottom: 1px solid #eee;
}

tr:hover {
    background: #f1f7ff;
}

/* REMOVE BUTTON */
.remove-btn {
    background: #dc3545;
    color: white;
    padding: 6px 10px;
    border-radius: 6px;
    text-decoration: none;
    font-size: 13px;
}

.remove-btn:hover {
    background: #b52a37;
}

/* EMPTY */
.empty {
    text-align: center;
    font-size: 20px;
    color: gray;
    padding: 30px;
}

/* TOTAL BOX */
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

/* BUTTONS */
.btn-group {
    margin-top: 25px;
    display: flex;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 10px;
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

.btn:hover {
    transform: scale(1.05);
    opacity: 0.9;
}

/* RESPONSIVE */
@media (max-width: 768px) {
    table {
        font-size: 13px;
    }

    .btn-group {
        flex-direction: column;
        align-items: center;
    }

    .total-box {
        text-align: center;
    }
}

</style>
</head>

<body>

<div class="container">

    <h2>🛒 Your Shopping Cart</h2>

    <div class="card">

        <!-- EMPTY CART -->
        <c:if test="${empty cart}">
            <div class="empty">😔 Your cart is empty</div>
        </c:if>

        <!-- CART DATA -->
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
                        <td>₹${c.product.price}</td>

                        <!-- Quantity badge -->
                        <td>
                            <span style="background:#17a2b8;color:white;padding:4px 8px;border-radius:5px;">
                                ${c.quantity}
                            </span>
                        </td>

                        <td>₹${c.totalPrice}</td>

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

            <!-- TOTAL -->
            <div class="total-box">
                Total Amount: ₹${total}
            </div>

        </c:if>

        <!-- BUTTONS -->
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