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

/* HEADER */
.header {
    width: 90%;
    margin: 20px auto;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

/* TABLE */
table {
    width: 95%;
    margin: 10px auto;
    border-collapse: collapse;
    background: white;
    box-shadow: 0 5px 15px rgba(0,0,0,0.1);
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

/* IMAGE */
img {
    width: 60px;
    height: 60px;
    object-fit: cover;
    border-radius: 5px;
}

/* DESCRIPTION */
.desc {
    max-width: 200px;
    text-align: left;
    font-size: 13px;
    color: #444;
}

/* BUTTONS */
.btn {
    padding: 6px 12px;
    text-decoration: none;
    color: white;
    border-radius: 4px;
    font-size: 13px;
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

<!-- BACK BUTTON -->
<div style="margin-bottom: 15px;">
    <a href="${pageContext.request.contextPath}/admin/dashboard">
        <button style="background: #34495e17; font-size: 20;">
            ⬅ Back to Dashboard
        </button>
    </a>
</div>

<div class="header">
    <h2>📦 Products Management</h2>

    <a class="add-btn"
       href="${pageContext.request.contextPath}/admin/product/add">
        + Add Product
    </a>
</div>

<table>

    <tr>
        <th>ID</th>
        <th>Image</th>
        <th>Name</th>
        <th>Price</th>
        <th>Category</th>
        <th>Description</th> <!-- ✅ NEW -->
        <th>Action</th>
    </tr>

    <c:forEach var="p" items="${products}">
        <tr>

            <td>${p.id}</td>

            <!-- IMAGE -->
            <td>
                <c:choose>
                    <c:when test="${not empty p.imagePath}">
                        <img src="${pageContext.request.contextPath}/resources/uploads/${p.imagePath}">
                    </c:when>
                    <c:otherwise>
                        <img src="https://via.placeholder.com/60">
                    </c:otherwise>
                </c:choose>
            </td>

            <td>${p.name}</td>
            <td>₹${p.price}</td>
            <td>${p.category}</td>

            <!-- ✅ DESCRIPTION (LIMITED TEXT) -->
            <td class="desc">
                <c:choose>
                    <c:when test="${not empty p.description}">
                        ${p.description.length() > 60
                          ? p.description.substring(0,60).concat('...')
                          : p.description}
                    </c:when>
                    <c:otherwise>
                        <i>No description</i>
                    </c:otherwise>
                </c:choose>
            </td>

            <td>
                <a class="btn edit"
                   href="${pageContext.request.contextPath}/admin/product/edit/${p.id}">
                   Edit
                </a>

                <a class="btn delete"
                   href="${pageContext.request.contextPath}/admin/product/delete/${p.id}"
                   onclick="return confirm('Delete this product?');">
                   Delete
                </a>
            </td>

        </tr>
    </c:forEach>

</table>

</body>
</html>