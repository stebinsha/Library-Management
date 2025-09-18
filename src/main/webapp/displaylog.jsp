<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Dashboard</title>
    <style>
         
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: url('images/library.jpg') no-repeat center center/cover;
            height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: flex-start;
            color: #333;
        }

        
        body::before {
            content: "";
            position: fixed;
            top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(0,0,0,0.55);
            z-index: 0;
        }
 
        h1 {
            position: relative;
            z-index: 1;
            margin: 0;
            padding: 25px 0;
            width: 100%;
            text-align: center;
            font-size: 2.2rem;
            font-weight: 700;
            color: #fff;
            background: rgba(0, 0, 0, 0.4);
            border-bottom: 2px solid rgba(255, 255, 255, 0.2);
            letter-spacing: 1px;
        }
 
        .card {
            position: relative;
            z-index: 1;
            background: rgba(255,255,255,0.95);
            max-width: 500px;
            width: 90%;
            margin-top: 60px;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.4);
            text-align: center;
            animation: fadeIn 0.8s ease-in-out;
        }

       
        .card h2 {
            font-size: 1.6rem;
            margin-bottom: 20px;
            color: #2c3e50;
        }

        
        .note {
            font-size: 1.05rem;
            color: #555;
            margin-bottom: 15px;
        } 
        .warning {
            font-size: 1.1rem;
            font-weight: 500;
            color: #e74c3c;
            margin: 15px 0;
        }
 
        .btn {
            display: inline-block;
            margin-top: 12px;
            padding: 12px 28px;
            font-size: 1rem;
            font-weight: 600;
            color: #fff;
            background: linear-gradient(135deg, #0073e6, #005bb5);
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        .btn:hover {
            background: linear-gradient(135deg, #005bb5, #004080);
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.25);
        } 
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(15px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>
    <h1>Welcome, ${logmodel.username}</h1>

    <c:choose>
        <c:when test="${bookIssued}">
            <div class="card">
                <h2>✅ You have already issued a book</h2>
                <p class="note">To view your issued books, click below:</p>
                <a href="${pageContext.request.contextPath}/mybooklistservlet" class="btn">📚 View Issued Books</a>
                <p class="warning">Want to issue more books?</p>
                <form action="booklist">
                    <button class="btn">➕ Issue Another Book</button>
                </form>
            </div>
        </c:when>
        <c:otherwise>
            <div class="card">
                <h2>❌ No Books Issued Yet</h2>
                <p class="note">You haven’t issued any book yet.</p>
                <a href="${pageContext.request.contextPath}/booklist" class="btn">📖  Issue Books</a>
            </div>
        </c:otherwise>
    </c:choose>
</body>
</html>
