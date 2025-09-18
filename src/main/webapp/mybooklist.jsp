<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>My Issued Books</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            background: url('images/library.jpg') no-repeat center center/cover;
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
        table {
        	position: relative;
            z-index: 1;
            width: 80%;
            margin: 20px auto;
            border-collapse: collapse;
            background: white;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        th, td {
            padding: 12px 15px;
            border: 1px solid #ddd;
            text-align: center;
        }
        th {
            background-color: #007BFF;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        .nobooks {
            text-align: center;
            color: red;
            font-size: 18px;
            margin-top: 30px;
        }
    </style>
</head>
<body>

<h1>📚 My Issued Books</h1>

<c:choose>
    <c:when test="${empty bookIssues}">
        <div class="nobooks">❌ You haven’t issued any book yet.</div>
    </c:when>
    <c:otherwise>
        <table>
            <thead>
                <tr>
                    <th>Book ID</th>
                    <th>Book Title</th>
                    <th>Issue Date</th>
                    <th>Return Date</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="dto" items="${bookIssues}">
                    <tr>
                        <td>${dto.book.id}</td>
                        <td>${dto.book.title}</td>
                        <td>${dto.issue.issueDate}</td>
                        <td>${dto.issue.returnDate}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </c:otherwise>
</c:choose>

</body>
</html>
