<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Not Registered</title>
    <meta http-equiv="refresh" content="10;url=UserLogin.html"> 

    <style>
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            background: url("images/library.jpg") no-repeat center center fixed;
            background-size: cover;
        }

        .error-box {
            background: rgba(0, 0, 0, 0.65);
            backdrop-filter: blur(6px);
            padding: 40px 35px;
            border-radius: 15px;
            text-align: center;
            width: 450px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.5);
            animation: fadeIn 1s ease-in-out;
            color: #f5f5f5;
        }

        .error-box h1 {
            font-size: 30px;
            font-weight: 600;
            color: #ff4d4d;
            margin-bottom: 15px;
            letter-spacing: 1px;
        }

        .error-box p {
            font-size: 16px;
            line-height: 1.5;
            margin: 8px 0 15px 0;
            color: #e0e0e0;
        }

        .redirect-note {
            font-size: 15px;
            color: #ffd966;
        }

        .btn-register {
            display: inline-block;
            margin-top: 15px;
            padding: 12px 28px;
            font-size: 16px;
            font-weight: 500;
            color: #fff;
            background: linear-gradient(135deg, #ff4d4d, #ff8080);
            border-radius: 8px;
            text-decoration: none;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(0,0,0,0.3);
        }

        .btn-register:hover {
            background: linear-gradient(135deg, #ff3333, #ff6666);
            transform: translateY(-3px);
            box-shadow: 0 6px 16px rgba(0,0,0,0.5);
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>
    <div class="error-box">
        <h1>❌ User Not Found</h1>
        <p>You are not registered yet.</p>
        <p class="redirect-note">You will be redirected to the <b>Register Page</b> in 10 seconds...<br>Or click below</p>
        <a href="UserLogin.html" class="btn-register">Go to Register Now</a>
    </div>
</body>
</html>
