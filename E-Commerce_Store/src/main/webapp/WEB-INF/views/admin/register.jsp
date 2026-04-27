
<!DOCTYPE html>
<html>
<head>
<title>Admin Register</title>

<style>
body {
    margin: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #43cea2, #185a9d);
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Card */
.register-container {
    background: #fff;
    padding: 40px;
    width: 350px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.2);
    text-align: center;
}

/* Title */
.register-container h2 {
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
    border-color: #43cea2;
    box-shadow: 0 0 5px rgba(67,206,162,0.5);
}

/* Button */
button {
    width: 100%;
    padding: 12px;
    background: linear-gradient(135deg, #43cea2, #185a9d);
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

/* Message */
.success {
    color: green;
    margin-top: 10px;
}

/* Link */
a {
    display: inline-block;
    margin-top: 15px;
    text-decoration: none;
    color: #185a9d;
    font-weight: bold;
}

a:hover {
    text-decoration: underline;
}
</style>

</head>

<body>

<div class="register-container">
    <h2>Admin Register</h2>

    <form action="register" method="post">
        <input type="text" name="username" placeholder="Enter Username" required/>
        <input type="password" name="password" placeholder="Enter Password" required/>

        <button type="submit">Register</button>
    </form>

    <p class="success">${success}</p>

    <a href="login">Already Admin? Login</a>
</div>

</body>
</html>

