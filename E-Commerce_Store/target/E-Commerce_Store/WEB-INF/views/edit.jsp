<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<head>
    <title>Update Product</title>

    <style>
        body {
            font-family: 'Segoe UI', Arial;
            background: linear-gradient(135deg, #4facfe, #00f2fe);
            margin: 0;
            padding: 0;
        }

        .container {
            width: 420px;
            margin: 60px auto;
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0px 8px 20px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }

        label {
            font-weight: 600;
            font-size: 14px;
        }

        input, select {
            width: 100%;
            padding: 10px;
            margin: 6px 0 15px 0;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        input:focus, select:focus {
            border-color: #4CAF50;
            outline: none;
            box-shadow: 0 0 5px rgba(76,175,80,0.3);
        }

        .btn {
            width: 100%;
            padding: 12px;
            background: linear-gradient(45deg, #4facfe, #007bff);
            border: none;
            color: white;
            font-size: 15px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }

        .btn:hover {
            background: linear-gradient(45deg, #007bff, #0056b3);
        }

        .back-btn {
            display: block;
            text-align: center;
            margin-top: 15px;
            text-decoration: none;
            color: #333;
            font-weight: bold;
        }

        .back-btn:hover {
            color: #007bff;
        }

        .preview {
            text-align: center;
            margin-bottom: 10px;
        }

        .preview img {
            max-width: 100px;
            border-radius: 8px;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Update Product</h2>

    <!-- 🔥 SAME SAVE API (UPSERT) -->
    <form action="${pageContext.request.contextPath}/save" method="post" enctype="multipart/form-data">

        <!-- Hidden ID -->
        <input type="hidden" name="id" value="${product.id}" />

        <label>Name:</label>
        <input type="text" name="name" value="${product.name}" required/>

        <label>Price:</label>
        <input type="number" name="price" value="${product.price}" required/>

        <label>Category:</label>
        <select name="category" required>
            <option value="">-- Select Category --</option>
            <option value="Phone" ${product.category == 'Phone' ? 'selected' : ''}>Phone</option>
            <option value="Laptop" ${product.category == 'Laptop' ? 'selected' : ''}>Laptop</option>
        </select>

        <label>Upload New Image:</label>
        <input type="file" name="imageFile" onchange="previewImage(event)"/>

        <!-- 🔥 Current Image Preview -->
        <div class="preview">
            <img id="imgPreview"
                 src="${pageContext.request.contextPath}/images/${product.imagePath}"
                 alt="Product Image"/>
        </div>

        <input type="submit" value="Update Product" class="btn"/>

    </form>

    <a href="${pageContext.request.contextPath}/" class="back-btn">⬅ Back to Home</a>

</div>

<script>
    function previewImage(event) {
        const reader = new FileReader();
        reader.onload = function(){
            const img = document.getElementById('imgPreview');
            img.src = reader.result;
        }
        reader.readAsDataURL(event.target.files[0]);
    }
</script>

</body>
</html>
