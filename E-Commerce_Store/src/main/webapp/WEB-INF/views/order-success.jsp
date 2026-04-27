<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<head>
    <title>Order Success</title>

    <style>
        body {
            font-family: Arial;
            background: linear-gradient(to right, #56ab2f, #a8e063);
            margin: 0;
            padding: 0;
        }

        .container {
            width: 450px;
            margin: 120px auto;
            background: white;
            padding: 30px;
            text-align: center;
            border-radius: 12px;
            box-shadow: 0px 0px 20px rgba(0,0,0,0.2);
        }

        .success-icon {
            font-size: 60px;
            color: #28a745;
            margin-bottom: 10px;
        }

        h2 {
            color: #333;
            margin-bottom: 10px;
        }

        p {
            color: #555;
            font-size: 15px;
            margin-bottom: 25px;
        }

        .btn {
            display: inline-block;
            padding: 10px 20px;
            background: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
        }

        .btn:hover {
            background: #0056b3;
        }

        .msg {
            font-size: 16px;
            color: #444;
            margin: 15px 0;
        }
    </style>

</head>
<body>

<div class="container">

    <div class="success-icon">✔</div>

    <h2>Order Placed Successfully!</h2>

    <div class="msg">
        ${msg}
    </div>

    <p>Thank you for shopping with us 😊<br>
       Your order will be delivered soon (Cash on Delivery).</p>

    <a href="${pageContext.request.contextPath}/" class="btn">
        ⬅ Back to Home
    </a>

</div>

</body>
</html>