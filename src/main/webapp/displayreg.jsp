<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registration Success</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: url('images/library.jpg') no-repeat center center fixed;
        background-size: cover;
    }

    .container {
        margin: 100px auto;
        padding: 35px 25px;
        background: rgba(255, 255, 255, 0.92); /* slightly more solid for readability */
        width: 420px;
        border-radius: 12px;
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.25);
        text-align: center;
        backdrop-filter: blur(4px); /* makes it look glassy */
    }

    h1 {
        color: #2c3e50;
        font-size: 26px;
        margin-bottom: 8px;
    }

    h2 {
        color: #28a745; /* success green */
        font-size: 20px;
        margin-bottom: 15px;
    }

    p {
        font-size: 15px;
        color: #555;
        margin-bottom: 22px;
    }

    a {
        display: inline-block;
        padding: 10px 22px;
        background: #007bff;
        color: white;
        text-decoration: none;
        border-radius: 6px;
        font-size: 15px;
        font-weight: 500;
        transition: all 0.3s ease;
    }

    a:hover {
        background: #0056b3;
        transform: translateY(-2px);
    }
</style>
</head>
<body>
    <div class="container">
        <h1>Welcome, ${registermodel.username} 👋</h1>
        <h2>✅ Registration Successful</h2>
        <p>You can now log in using your credentials.</p>
        <a href="UserLogin.html">🔐 Go to Login Page</a>
    </div>
</body>
</html>
