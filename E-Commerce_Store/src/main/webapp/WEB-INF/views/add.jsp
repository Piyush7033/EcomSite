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
        transition: 0.3s;
    }

    .box:hover {
        transform: translateY(-3px);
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
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 14px;
        transition: 0.2s;
    }

    input:focus, select:focus {
        border-color: #4CAF50;
        outline: none;
        box-shadow: 0 0 5px rgba(76, 175, 80, 0.3);
    }

    .btn {
        width: 100%;
        padding: 12px;
        background: linear-gradient(45deg, #4CAF50, #2e7d32);
        color: white;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        font-size: 15px;
        font-weight: bold;
    }

    .btn:hover {
        background: linear-gradient(45deg, #388e3c, #1b5e20);
    }

    .back {
        display: block;
        text-align: center;
        margin-top: 12px;
        text-decoration: none;
        color: #1976d2;
        font-size: 14px;
    }

    .back:hover {
        text-decoration: underline;
    }

    .preview {
        text-align: center;
        margin-bottom: 10px;
    }

    .preview img {
        max-width: 100px;
        border-radius: 8px;
        display: none;
    }
</style>

<div class="box">

    <h2>${product.id == 0 ? "Add Product" : "Update Product"}</h2>

    <form action="${pageContext.request.contextPath}/save" method="post" enctype="multipart/form-data">

        <!--  IMPORTANT (for update) -->
        <input type="hidden" name="id" value="${product.id}" />

        <label>Name</label>
        <input type="text" name="name" value="${product.name}" required/>

        <label>Price</label>
        <input type="number" name="price" value="${product.price}" required/>

        <label>Category</label>
        <select name="category" required>
            <option value="">-- Select Category --</option>
            <option value="Phone" ${product.category == 'Phone' ? 'selected' : ''}>Phone</option>
            <option value="Laptop" ${product.category == 'Laptop' ? 'selected' : ''}>Laptop</option>
        </select>

        <label>Image</label>
        <input type="file" name="imageFile" onchange="previewImage(event)"/>

        <!--  Image Preview -->
        <div class="preview">
            <img id="imgPreview"/>
        </div>

        <input type="submit" value="Save Product" class="btn"/>

    </form>

    <a href="${pageContext.request.contextPath}/" class="back">
        Back to Home
    </a>

</div>

<script>
    function previewImage(event) {
        const reader = new FileReader();
        reader.onload = function(){
            const img = document.getElementById('imgPreview');
            img.src = reader.result;
            img.style.display = 'block';
        }
        reader.readAsDataURL(event.target.files[0]);
    }
</script>