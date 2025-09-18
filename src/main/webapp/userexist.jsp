<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Message</title>

 
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

<style>
    body {
        margin: 0;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        font-family: 'Poppins', sans-serif;
        background: url("images/library.jpg") no-repeat center center/cover;
    }

    .card {
        background: rgba(0, 0, 0, 0.7);  
        border-radius: 12px;
        text-align: center;
        width: 420px;
        color: #f1f1f1;
        box-shadow: 0 8px 24px rgba(0,0,0,0.6);
        backdrop-filter: blur(4px);
        animation: fadeIn 0.6s ease-in-out;
    }

    h1 {
        color: #ffb74d;  
        font-size: 26px;
        margin-bottom: 15px;
        font-weight: 600;
    }

    p {
        font-size: 15px;
        color: #dcdcdc;
        margin-bottom: 25px;
    }

    a {
        display: inline-block;
        padding: 12px 28px;
        background: linear-gradient(135deg, #ff9800, #f57c00);
        color: #fff;
        font-size: 15px;
        font-weight: 600;
        text-decoration: none;
        border-radius: 30px;
        transition: background 0.3s ease, transform 0.2s ease;
    }

    a:hover {
        background: linear-gradient(135deg, #e68900, #d35400);
        transform: translateY(-2px);
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(10px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>
    <div class="card">
        <h1>${error}</h1>
        <p>You will be redirected shortly…</p>
        <a href="UserLogin.html">🔐 Go to Login</a>
    </div>
</body>
</html>
