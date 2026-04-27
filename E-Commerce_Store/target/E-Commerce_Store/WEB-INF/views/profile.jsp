<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Profile Page</title>

    <style>
        body {
            font-family: Arial;
            background: linear-gradient(135deg, #e3f2fd, #fce4ec);
            margin: 0;
        }

        .box {
            width: 420px;
            margin: 80px auto;
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }

        .info {
            margin: 12px 0;
            font-size: 16px;
            padding: 8px;
            border-bottom: 1px solid #eee;
        }

        .label {
            font-weight: bold;
            color: #444;
        }

        .btn {
            display: block;
            text-align: center;
            margin-top: 20px;
            padding: 10px;
            background: #2874f0;
            color: white;
            text-decoration: none;
            border-radius: 6px;
        }

        .btn:hover {
            background: #0b5ed7;
        }

        .error {
            text-align: center;
            color: red;
        }
    </style>
</head>

<body>

<div class="box">

    <h2>User Profile</h2>

    <!-- 🔥 FIX: use correct session object -->
    <c:if test="${not empty sessionScope.customer}">

        <div class="info">
            <span class="label">ID:</span>
            ${sessionScope.customer.id}
        </div>

        <div class="info">
            <span class="label">Name:</span>
            ${sessionScope.customer.name}
        </div>

        <div class="info">
            <span class="label">Email:</span>
            ${sessionScope.customer.email}
        </div>

        <div class="info">
            <span class="label">Phone:</span>
            ${sessionScope.customer.phone}
        </div>

        <div class="info">
            <span class="label">Address:</span>
            ${sessionScope.customer.address}
        </div>

        <a href="${pageContext.request.contextPath}/" class="btn">
            Back to Home
        </a>

    </c:if>

    <!-- If not logged in -->
    <c:if test="${empty sessionScope.customer}">
        <div class="error">
            You are not logged in.
        </div>

        <a href="${pageContext.request.contextPath}/login" class="btn">
            Go to Login
        </a>
    </c:if>

</div>

</body>
</html>