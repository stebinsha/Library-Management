<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Book List</title>
    <style>
 
body {
    font-family: 'Segoe UI', Tahoma, sans-serif;
    background: #f4f6f9;
    margin: 0;
    padding: 0;
    color: #333;
     background: url('images/library.jpg') no-repeat center center/cover;
        }
            
             body::before {
            content: "";
            position: fixed;
            top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(0,0,0,0.55);
            z-index: 0;
        }

 
.header-container {
		 	background: linear-gradient(120deg, #004e92, #000428);
			position: relative;
		    z-index: 1;
	        width: 100%;
            font-weight: 700;
  	        color: #fff;
		    border-bottom: 2px solid rgba(255, 255, 255, 0.2);
	        letter-spacing: 1px;
		    text-align: center;
		    box-shadow: 0 4px 15px rgba(0,0,0,0.15);
}

.header-container h2 {
   
    color: #fff;
    font-size: 30px;
    font-weight: 600;
    margin: 0;
    letter-spacing: 1px;
    padding: 10px 0;
}

table {
	position: relative;
    z-index: 1;
    width: 90%;
    margin: 40px auto;
    border-collapse: collapse;
    background: #fff;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0 8px 25px rgba(0,0,0,0.08);
}

th, td {
    padding: 14px 16px;
    text-align: left;
}

th {
    background: #023e8a;
    color: white;
    font-size: 0.95rem;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

tr:nth-child(even) {
    background: #f9fbfd;
}

tr:hover {
    background: #e9f4ff;
}

.no-data {
    text-align: center;
    color: #ff4d4d;
    font-size: 18px;
    margin-top: 20px;
}
.issue {
    color: white;
    background: #2563eb;  
    border-radius: 6px;
    padding: 8px 14px;
    font-weight: bold;
    border: none;
    cursor: pointer;
    font-size: 0.9rem;
    transition: all 0.3s ease;
}

.issue:hover {
    background: #1e40af;
    box-shadow: 0 4px 10px rgba(0,0,0,0.15);
}

 
.issue.issued {
    background: #16a34a;
    cursor: not-allowed;
}

.issue.issued:hover {
    background: #15803d;
    box-shadow: none;
}

form {
    margin: 0;
}
    </style>
</head>
<body>

<div class="header-container">
    <h2>Available Books</h2>
</div>

<table>
    <thead>
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Author</th>
            <th>Category</th>
            <th>Action</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="book" items="${bookList}">
            <tr>
                <td>${book.id}</td>
                <td>${book.title}</td>
                <td>${book.author}</td>
                <td>${book.category}</td>
                <td>
                    <form action="issueservlet" method="post">
                        <input type="hidden" name="bookid" value="${book.id}">

                        <c:choose>
                          
                            <c:when test="${book.issued}">
                                <button class="issue issued" type="button" disabled>Issued</button>
                            </c:when>
 
                            <c:otherwise>
                                <button class="issue" type="submit">Issue Book</button>
                            </c:otherwise>
                        </c:choose>

                    </form>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>

</body>
</html>
