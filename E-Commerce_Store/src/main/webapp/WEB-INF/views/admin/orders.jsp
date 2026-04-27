<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Admin Orders</title>

    <style>
        body {
            font-family: Arial;
            background: #f4f6f9;
            margin: 0;
            padding: 20px;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        .orders-table {
            width: 100%;
            border-collapse: collapse;
            background: #fff;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
        }

        .orders-table thead {
            background: linear-gradient(135deg, #3498db, #2c3e50);
            color: white;
        }

        .orders-table th, .orders-table td {
            padding: 14px;
            text-align: center;
        }

        .orders-table tbody tr {
            transition: 0.3s;
        }

        .orders-table tbody tr:hover {
            background: #f1f6ff;
            transform: scale(1.01);
        }

        .status {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            color: white;
        }

        .PENDING { background: #f39c12; }
        .SHIPPED { background: #3498db; }
        .DELIVERED { background: #2ecc71; }

        select {
            padding: 6px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        button {
            padding: 6px 12px;
            border: none;
            background: #2ecc71;
            color: white;
            border-radius: 5px;
            cursor: pointer;
        }

        button:hover {
            background: #27ae60;
        }
    </style>
</head>

<body>

<h2>All Orders</h2>

<div style="margin-bottom: 15px;">
    <a href="${pageContext.request.contextPath}/admin/dashboard">
        <button style="background:#34495e;">⬅ Back to Dashboard</button>
    </a>
</div>


<table class="orders-table">
    <thead>
        <tr>
            <th>ID</th>
            <th>Order ID</th>
            <th>User</th>
            <th>Total</th>
            <th>Status</th>
            <th>Date</th>
            <th>Update</th>
        </tr>
    </thead>

    <tbody>
        <c:forEach var="order" items="${orders}">
            <tr>

                <!-- DB ID -->
                <td><b>#${order.id}</b></td>

                <!-- Order ID -->
                <td>${order.orderId}</td>

                <!-- USER (String) -->
                <td>${order.user}</td>

                <!-- TOTAL -->
                <td>₹ ${order.total}</td>

                <!-- STATUS -->
                <td>
                    <span class="status ${order.status}">
                        ${order.status}
                    </span>
                </td>

                <!-- DATE -->
                <td>${order.orderDate}</td>

                <!-- UPDATE STATUS -->
                <td>
                    <form action="${pageContext.request.contextPath}/admin/order/update" method="post">
                        <input type="hidden" name="id" value="${order.id}" />

                        <select name="status">
                            <option value="PENDING" ${order.status == 'PENDING' ? 'selected' : ''}>PENDING</option>
                            <option value="SHIPPED" ${order.status == 'SHIPPED' ? 'selected' : ''}>SHIPPED</option>
                            <option value="DELIVERED" ${order.status == 'DELIVERED' ? 'selected' : ''}>DELIVERED</option>
                        </select>

                        <button type="submit">Update</button>
                    </form>
                </td>

            </tr>
        </c:forEach>

        <!-- IF NO DATA -->
        <c:if test="${empty orders}">
            <tr>
                <td colspan="7">No Orders Found</td>
            </tr>
        </c:if>

    </tbody>
</table>

</body>
</html>