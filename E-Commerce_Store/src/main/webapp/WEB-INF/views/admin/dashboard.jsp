<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Admin Dashboard</title>

    <style>
        body {
            font-family: Arial;
            margin: 0;
            background: #f4f6f9;
        }

        .navbar {
            background: #2c3e50;
            color: white;
            padding: 15px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .navbar a {
            color: white;
            text-decoration: none;
            margin-left: 15px;
        }

        .container {
            padding: 30px;
        }

        .cards {
            display: flex;
            gap: 20px;
        }

        .card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            width: 200px;
            box-shadow: 0px 2px 8px rgba(0,0,0,0.1);
        }

        .card h2 {
            margin: 0;
            font-size: 18px;
            color: #555;
        }

        .card p {
            font-size: 28px;
            margin: 10px 0 0 0;
            font-weight: bold;
            color: #2c3e50;
        }

        .menu {
            margin-top: 25px;
        }

        .menu a {
            display: inline-block;
            margin-right: 15px;
            padding: 10px 15px;
            background: #3498db;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }

        .menu a:hover {
            background: #2980b9;
        }

        .add-btn {
            background: #27ae60;
        }

        .add-btn:hover {
            background: #1e8449;
        }
    </style>
</head>

<body>

<!-- 🔐 PROTECT PAGE -->
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect(request.getContextPath() + "/admin/login");
        return;
    }
%>

<!-- NAVBAR -->
<div class="navbar">

    <div><b>Admin Dashboard</b></div>

    <div>
        <a href="${pageContext.request.contextPath}/admin/dashboard">Home</a>
        <a href="${pageContext.request.contextPath}/admin/products">Manage Products</a>
        <a href="${pageContext.request.contextPath}/admin/orders">View Orders</a>

        <!-- ✅ ADMIN INFO + LOGOUT -->
        <c:if test="${not empty sessionScope.admin}">
            <span style="margin-left:10px;">
                Hi, ${sessionScope.admin.username}
            </span>

            <a href="${pageContext.request.contextPath}/admin/logout">
                Logout
            </a>
        </c:if>
    </div>
</div>

<!-- CONTENT -->
<div class="container">

    <h2>Welcome Admin 👋</h2>

    <!-- STATS CARDS -->
    <div class="cards">

        <div class="card">
            <h2>Total Products</h2>
            <p>${totalProducts}</p>
        </div>

        <div class="card">
            <h2>Total Orders</h2>
            <p>${totalOrders}</p>
        </div>

    </div>

    <!-- QUICK MENU -->
    <div class="menu">
        <h3>Quick Actions</h3>

        <a class="add-btn"
           href="${pageContext.request.contextPath}/admin/product/add">
            + Add Product
        </a>

        <a href="${pageContext.request.contextPath}/admin/products">
            Manage Products
        </a>

        <a href="${pageContext.request.contextPath}/admin/orders">
            View Orders
        </a>
    </div>

</div>

</body>
</html>