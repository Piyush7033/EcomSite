
<!DOCTYPE html>

<head>
<title>Admin Login</title>

<style>
body {
    margin: 0;
    font-family: 'Segue UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #667eea, #764ba2);
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Card */
.login-container {
    background: #fff;
    padding: 40px;
    width: 350px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.2);
    text-align: center;
}

/* Title */
.login-container h2 {
    margin-bottom: 25px;
    color: #333;
}

/* Inputs */
input {
    width: 100%;
    padding: 12px;
    margin: 10px 0;
    border: 1px solid #ccc;
    border-radius: 8px;
    outline: none;
    transition: 0.3s;
}

input:focus {
    border-color: #667eea;
    box-shadow: 0 0 5px rgba(102,126,234,0.5);
}

/* Button */
button {
    width: 100%;
    padding: 12px;
    background: linear-gradient(135deg, #667eea, #764ba2);
    border: none;
    color: white;
    font-size: 16px;
    border-radius: 8px;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    transform: scale(1.05);
    opacity: 0.9;
}

/* Messages */
.error {
    color: red;
    margin-top: 10px;
}

.success {
    color: green;
    margin-top: 10px;
}

/* Link */
a {
    display: inline-block;
    margin-top: 15px;
    text-decoration: none;
    color: #667eea;
    font-weight: bold;
}

a:hover {
    text-decoration: underline;
}
</style>

</head>

<body>

<div class="login-container">
    <h2>Admin Login</h2>

    <form action="login" method="post">
        <input type="text" name="username" placeholder="Enter Username" required/>
        <input type="password" name="password" placeholder="Enter Password" required/>

        <button type="submit">Login</button>
    </form>

    <p class="error">${error}</p>
    <p class="success">${success}</p>

    <a href="register">Create Admin Account</a>
</div>

</body>
</html>

