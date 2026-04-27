<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Register</title>

    <style>
        body {
            font-family: Arial;
            background: linear-gradient(135deg, #ff9a9e, #fad0c4);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .box {
            background: white;
            padding: 30px;
            border-radius: 10px;
            width: 320px;
            text-align: center;
        }

        input {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
        }

        button {
            width: 100%;
            padding: 10px;
            background: #4CAF50;
            color: white;
            border: none;
        }
    </style>
</head>

<body>

<div class="box">
    <h2>Register</h2>

    <form action="register" method="post">

        <input type="text" name="name" placeholder="Enter Name" required>

        <input type="email" name="email" placeholder="Enter Email" required>

        <input type="text" name="phone" placeholder="Enter Phone" required>

        <input type="text" name="address" placeholder="Enter Address" required>

        <input type="password" name="password" placeholder="Enter Password" required>

        <button type="submit">Register</button>
    </form>
</div>

</body>
</html>