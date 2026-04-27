<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
<title>Admin Products</title>

<style>
body {
    font-family: Arial;
    background: #f1f3f6;
}

.header {
    width: 90%;
    margin: 20px auto;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

table {
    width: 90%;
    margin: 10px auto;
    border-collapse: collapse;
    background: white;
}

th, td {
    padding: 12px;
    border: 1px solid #ddd;
    text-align: center;
}

th {
    background: #2874f0;
    color: white;
}

.btn {
    padding: 5px 10px;
    text-decoration: none;
    color: white;
    border-radius: 4px;
}

.edit { background: orange; }
.delete { background: red; }

.add-btn {
    background: green;
    color: white;
    padding: 10px 15px;
    text-decoration: none;
    border-radius: 5px;
}
</style>
</head>

<body>

<!-- HEADER WITH ADD BUTTON -->
<div class="header">
    <h2>Products Management</h2>

    <!-- ✅ ADD PRODUCT BUTTON (FIXED) -->
    <a class="add-btn"
       href="${pageContext.request.contextPath}/admin/product/add">
        + Add Product
    </a>
</div>

<table>

    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Price</th>
        <th>Category</th>
        <th>Action</th>
    </tr>

    <c:forEach var="p" items="${products}">

        <tr>
            <td>${p.id}</td>
            <td>${p.name}</td>
            <td>${p.price}</td>
            <td>${p.category}</td>
            <td>
                <a class="btn edit"
                   href="${pageContext.request.contextPath}/admin/product/edit/${p.id}">
                   Edit
                </a>

                <a class="btn delete"
                   href="${pageContext.request.contextPath}/admin/product/delete/${p.id}">
                   Delete
                </a>
            </td>
        </tr>

    </c:forEach>

</table>

</body>
</html>