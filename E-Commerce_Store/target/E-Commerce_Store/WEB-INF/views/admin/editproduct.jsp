<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<head><title>Edit Product</title></head>

<body>

<h2>Edit Product</h2>

<form action="${pageContext.request.contextPath}/admin/product/update" method="post">

<input type="hidden" name="id" value="${product.id}">

Name: <input type="text" name="name" value="${product.name}"><br><br>

Price: <input type="text" name="price" value="${product.price}"><br><br>

Category: <input type="text" name="category" value="${product.category}"><br><br>

<button type="submit">Update</button>

</form>

</body>
</html>