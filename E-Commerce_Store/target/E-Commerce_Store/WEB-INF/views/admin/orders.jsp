<style>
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
        display: inline-block;
    }

    .Pending { background: #f39c12; }
    .Shipped { background: #3498db; }
    .Delivered { background: #2ecc71; }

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
        transition: 0.3s;
    }

    button:hover {
        background: #27ae60;
    }
</style>

<table class="orders-table">
    <thead>
        <tr>
            <th>ID</th>
            <th>User</th>
            <th>Total</th>
            <th>Status</th>
            <th>Update</th>
        </tr>
    </thead>

```
<tbody>
    <c:forEach var="order" items="${orders}">
        <tr>
            <td><b>#${order.id}</b></td>

            <!-- USER -->
            <td>
                <c:choose>
                    <c:when test="${not empty order.user}">
                        ${order.user.name}
                    </c:when>
                    <c:when test="${not empty order.username}">
                        ${order.username}
                    </c:when>
                    <c:otherwise>
                        N/A
                    </c:otherwise>
                </c:choose>
            </td>

            <td>₹ ${order.totalAmount}</td>

            <!-- STATUS BADGE -->
            <td>
                <span class="status ${order.status}">
                    ${order.status}
                </span>
            </td>

            <!-- UPDATE -->
            <td>
                <form action="${pageContext.request.contextPath}/admin/order/update" method="post">
                    <input type="hidden" name="id" value="${order.id}" />

                    <select name="status">
                        <option>Pending</option>
                        <option>Shipped</option>
                        <option>Delivered</option>
                    </select>

                    <button type="submit">Update</button>
                </form>
            </td>
        </tr>
    </c:forEach>
</tbody>
```

</table>
