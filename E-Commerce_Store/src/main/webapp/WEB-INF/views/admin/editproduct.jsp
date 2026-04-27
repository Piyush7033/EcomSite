<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page pageEncoding="UTF-8" %>

<html>
<head>
    <title>Edit Product</title>

<style>
body {
    font-family: 'Segoe UI', Arial;
    background: #f5f7fa;
}

.box {
    width: 420px;
    margin: 60px auto;
    background: #fff;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.1);
}

input, textarea {
    width: 100%;
    padding: 10px;
    margin: 6px 0 15px 0;
    border: 1px solid #ccc;
    border-radius: 6px;
}

textarea {
    resize: none;
}

.btn {
    width: 100%;
    padding: 12px;
    background: #28a745;
    color: white;
    border: none;
    border-radius: 6px;
    cursor: pointer;
}
</style>
</head>

<body>

<div class="box">

<h2>Edit Product</h2>

<form action="${pageContext.request.contextPath}/admin/product/update"
      method="post"
      enctype="multipart/form-data">

    <!-- ID -->
    <input type="hidden" name="id" value="${product.id}">

    <!-- NAME -->
    <label>Name</label>
    <input type="text" name="name" value="${product.name}" required>

    <!-- PRICE -->
    <label>Price</label>
    <input type="number" name="price" value="${product.price}" required>

    <!-- CATEGORY -->
    <label>Category</label>
    <input type="text" name="category" value="${product.category}" required>

    <!-- ✅ DESCRIPTION -->
    <label>Description</label>
    <textarea name="description" rows="4" required>${product.description}</textarea>

    <!-- ✅ IMAGE -->
    <label>Update Image</label>
    <input type="file" name="image">

    <!-- OLD IMAGE -->
    <c:if test="${not empty product.imagePath}">
        <p>Current Image:</p>
        <img src="${pageContext.request.contextPath}/resources/uploads/${product.imagePath}" width="100">
    </c:if>

    <button type="submit" class="btn">Update Product</button>

</form>

</div>

</body>
</html>