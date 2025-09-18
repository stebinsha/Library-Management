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
 
form {
    margin: 0;
}
a {
    color: white;
    background: #2563eb;  
    border-radius: 6px;
    padding: 8px 14px;   
    border: none;
    cursor: pointer;
    text-decoration:none;
    font-size: 0.9rem;
    transition: all 0.3s ease;
}
 
 select {
    padding: 6px 12px;
    border: 1px solid #ccc;
    border-radius: 6px;
    font-size: 0.9rem;
    background-color: #f9fafb;
    color: #333;
    cursor: pointer;
    transition: all 0.3s ease;
    outline: none;
}

 
select:hover {
    border-color: #2563eb;
    background-color: #eef3ff;
}
 
select:focus {
    border-color: #1d4ed8;
    box-shadow: 0 0 5px rgba(37, 99, 235, 0.4);
    background-color: #fff;
}
 
option {
    padding: 8px;
    background-color: #fff;
    color: #333;
}

 
option[value="Active"] {
    background-color: #e0f7e9;  
    color: #065f46; 
    font-weight: 600;
}
 
option[value="Inactive"] {
    background-color: #fde2e2;  
    color: #991b1b;  
    font-weight: 600;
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
            <th>Status</th>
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
                 <form action="updatebooklist" method="post">
        
        <input type="hidden" name="bookid" value="${book.id}">

        <select name="status" onchange="return confirmReturn(this)" data-prev="${book.status}">
            <option value="Active"   ${book.status eq 'Active' ? 'selected' : ''}>Active</option>
            <option value="Inactive" ${book.status eq 'Inactive' ? 'selected' : ''}>Inactive</option>            
        </select>
    </form></td>
            </tr>
        </c:forEach>
    </tbody>
</table>
<script>
function confirmReturn(selectElement) {
    let previousValue = selectElement.getAttribute("data-prev") || "Active";

    if (selectElement.value === "Inactive") {
        let confirmed = confirm("Are you sure you want to mark this book as Inactive?");
        if (confirmed) {
            selectElement.form.submit(); 
        } else {
            selectElement.value = previousValue; 
        }
    } else {
        selectElement.form.submit();
    }
}

</script>
</body>
</html>
