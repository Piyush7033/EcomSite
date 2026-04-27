<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<head>
    <title>Add Product</title>
</head>

<body>

<h2>Add Product</h2>

<form action="${pageContext.request.contextPath}/admin/product/add" method="post">

    Name: <input type="text" name="name"><br><br>

    Price: <input type="text" name="price"><br><br>

    Category: <input type="text" name="category"><br><br>

    <button type="submit">Save Product</button>

</form>

</body>
</html>
