<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Checkout</title>

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            background: linear-gradient(to right, #eef2f3, #dbe9f4);
        }

        .container {
            width: 85%;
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
            border-radius: 10px;
            overflow: hidden;
            margin-top: 10px;
        }

        th {
            background: linear-gradient(to right, #007bff, #00bcd4);
            color: white;
            padding: 14px;
            text-transform: uppercase;
            font-size: 14px;
        }

        td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #eee;
        }

        tr:hover {
            background: #f1f7ff;
            transition: 0.3s;
        }

        /* TOTAL BOX */
        .total {
            text-align: right;
            font-size: 22px;
            font-weight: bold;
            margin-top: 20px;
            color: #222;
            padding: 10px;
            border-top: 2px dashed #ccc;
        }

        /* BUTTON */
        .btn {
            margin-top: 20px;
            padding: 14px 22px;
            background: linear-gradient(to right, #28a745, #20c997);
            color: white;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            transition: 0.3s;
            width: 100%;
        }

        .btn:hover {
            transform: scale(1.02);
            opacity: 0.9;
        }

        /* BACK LINK */
        .back {
            display: inline-block;
            margin-top: 15px;
            text-decoration: none;
            color: #007bff;
            font-weight: 500;
        }

        .back:hover {
            text-decoration: underline;
        }

        /* EMPTY CART */
        .empty {
            text-align: center;
            font-size: 20px;
            color: gray;
            padding: 30px;
        }

        /* RESPONSIVE */
        @media (max-width: 768px) {
            table {
                font-size: 13px;
            }

            .btn {
                font-size: 14px;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <h2>💳 Secure Checkout</h2>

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
                    <th>Quantity</th>
                    <th>Total Price</th>
                </tr>

                <c:forEach var="c" items="${cart}">
                    <tr>
                        <td>${c.product.name}</td>
                        <td>${c.quantity}</td>
                        <td>₹${c.totalPrice}</td>
                    </tr>
                </c:forEach>

            </table>

            <div class="total">
                Final Amount: ₹${total}
            </div>

            <!-- ORDER FORM -->
            <form action="${pageContext.request.contextPath}/place-order" method="post">
                <button type="submit" class="btn">
                    🛒 Place Order Now
                </button>
            </form>

        </c:if>

        <!-- BACK -->
        <a href="${pageContext.request.contextPath}/cart" class="back">
            ⬅ Back to Cart
        </a>

    </div>

</div>

</body>
</html>