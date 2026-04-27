<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
<title>Admin - Product Form</title>

<style>
body {
    font-family: 'Segoe UI', Arial;
    background: linear-gradient(135deg, #e3f2fd, #fce4ec);
    margin: 0;
    padding: 0;
}

.box {
    width: 420px;
    margin: 60px auto;
    background: #fff;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.1);
}

h2 {
    text-align: center;
}

input, select, textarea {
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
    background: #4CAF50;
    color: white;
    border: none;
    border-radius: 6px;
    cursor: pointer;
}

.preview img {
    max-width: 100px;
    display: none;
}
</style>
</head>

<body>

<div class="box">

    <h2>
        <c:choose>
            <c:when test="${empty product.id}">Add Product</c:when>
            <c:otherwise>Edit Product</c:otherwise>
        </c:choose>
    </h2>

    <form action="${pageContext.request.contextPath}/admin/saveProduct"
          method="post"
          enctype="multipart/form-data">

        <input type="hidden" name="id" value="${product.id}" />

        <!-- NAME -->
        <label>Name</label>
        <input type="text" name="name" value="${product.name}" required/>

        <!-- PRICE -->
        <label>Price</label>
        <input type="number" name="price" value="${product.price}" required/>

        <!-- CATEGORY -->
        <label>Category</label>
        <select name="category" required>
            <option value="">Select</option>
            <option value="Phone" ${product.category == 'Phone' ? 'selected' : ''}>Phone</option>
            <option value="Laptop" ${product.category == 'Laptop' ? 'selected' : ''}>Laptop</option>
        </select>

        <!-- ✅ NEW DESCRIPTION FIELD -->
        <label>Description</label>
        <textarea name="description" rows="4" required>${product.description}</textarea>

        <!-- IMAGE -->
        <label>Image</label>
        <input type="file" name="image" onchange="previewImage(event)"/>

        <div class="preview">
            <img id="imgPreview"/>
        </div>

        <!-- OLD IMAGE -->
        <c:if test="${not empty product.imagePath}">
            <p>Current Image:</p>
            <img src="${pageContext.request.contextPath}/resources/uploads/${product.imagePath}" width="100"/>
        </c:if>

        <input type="submit" value="Save Product" class="btn"/>

    </form>

    <div style="margin-bottom: 15px;">
        <a href="${pageContext.request.contextPath}/admin/dashboard">
            <button style="background: #34495e2e; margin-left: 100px; font-size: 20;">
                ⬅ Back to Dashboard
            </button>
        </a>
    </div>

</div>

<script>
function previewImage(event) {
    const img = document.getElementById("imgPreview");
    img.src = URL.createObjectURL(event.target.files[0]);
    img.style.display = "block";
}
</script>

</body>
</html>