<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
<title>Login</title>

<style>
body {
    margin: 0;
    font-family: Arial;
    background: linear-gradient(135deg, #74ebd5, #9face6);
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.login-box {
    background: white;
    padding: 30px;
    width: 340px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.2);
    text-align: center;
}

h2 {
    margin-bottom: 20px;
    color: #333;
}

input {
    width: 100%;
    padding: 10px;
    margin: 10px 0;
    border: 1px solid #ccc;
    border-radius: 6px;
    outline: none;
}

input:focus {
    border-color: #6c63ff;
    box-shadow: 0 0 5px rgba(108,99,255,0.3);
}

button {
    width: 100%;
    padding: 10px;
    background: #6c63ff;
    color: white;
    border: none;
    border-radius: 6px;
    font-size: 16px;
    cursor: pointer;
}

button:hover {
    background: #4f46e5;
}

.msg-error {
    color: red;
    font-size: 14px;
    margin-top: 10px;
}

.msg-success {
    color: green;
    font-size: 14px;
    margin-top: 10px;
}

a {
    display: block;
    margin-top: 10px;
    color: #6c63ff;
    text-decoration: none;
}

a:hover {
    text-decoration: underline;
}
</style>
</head>

<body>

<div class="login-box">

    <h2>Login</h2>

    <!-- SUCCESS MESSAGE -->
    <c:if test="${not empty message}">
        <script>
            alert("${message}");
        </script>
    </c:if>

    <!-- ERROR MESSAGE (SAFE DISPLAY) -->
    <c:if test="${not empty error}">
        <div class="msg-error">${error}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/login" method="post">

        <input type="email" name="email" placeholder="Enter Email" required>

        <input type="password" name="password" placeholder="Enter Password" required>

        <button type="submit">Login</button>

    </form>

    <a href="${pageContext.request.contextPath}/register">Create Account</a>
    <a href="${pageContext.request.contextPath}/">Back to Home</a>

</div>

</body>
</html>