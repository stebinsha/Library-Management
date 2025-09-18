<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Book</title>
<style>
 
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

/* Background */
body {
    font-family: 'Segoe UI', Tahoma, sans-serif;
    background: url('images/library.jpg') no-repeat center center fixed;
    background-size: cover;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    color: #333;
}
 
.form-container {
    background: rgba(255, 255, 255, 0.92);  
    padding: 35px 40px;
    border-radius: 15px;
    box-shadow: 0 10px 35px rgba(0,0,0,0.35);
    width: 420px;
    animation: fadeIn 0.8s ease-in-out;
}
 
h2 {
    margin-bottom: 25px;
    font-size: 1.8rem;
    color: #2c3e50;
    font-weight: bold;
    text-align: center;
    letter-spacing: 1px;
}

 
table {
    width: 100%;
    border-collapse: collapse;
}

th {
    text-align: left;
    padding: 12px 0 8px;
    font-weight: 600;
    color: #2c3e50;
    font-size: 0.95rem;
}

td {
    padding: 8px 0 18px;
}

 
input[type="text"] {
    width: 100%;
    padding: 12px 14px;
    border: 1px solid #ccc;
    border-radius: 8px;
    outline: none;
    transition: 0.3s ease;
    font-size: 0.95rem;
}

input[type="text"]:focus {
    border: 1px solid #007bff;
    box-shadow: 0 0 6px rgba(0,123,255,0.4);
}
 
input[type="submit"] {
    width: 100%;
    background: linear-gradient(135deg, #007bff, #0056b3);
    color: #fff;
    padding: 12px;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    font-size: 1rem;
    font-weight: 600;
    transition: all 0.3s ease;
    margin-top: 10px;
}

input[type="submit"]:hover {
    background: linear-gradient(135deg, #0056b3, #00408a);
    transform: translateY(-2px);
    box-shadow: 0 6px 18px rgba(0,0,0,0.25);
}
 
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
}
</style>
</head>
<body>
    <div class="form-container">
        <h2>📚 Add New Book</h2>
        <form action="adminbooklist" method="post">
            <table>
                <tr>
                    <th>Book Title:</th>
                    <td><input type="text" name="title" required></td>
                </tr>
                <tr>
                    <th>Author Name:</th>
                    <td><input type="text" name="author" required></td>
                </tr>
                <tr>
                    <th>Category:</th>
                    <td><input type="text" name="category" required></td>
                </tr>
                <tr>
                    <td colspan="2">
                        <input type="submit" value="➕ Add Book">
                    </td>
                </tr>
            </table>
        </form>
    </div>
</body>
</html>
