<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Issue List</title>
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
            width: 70%; 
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
            letter-spacing: 0.5px;
        }

        tr:nth-child(even) {
            background: #f9fbfd;
        }

        tr:hover {
            background: #e9f4ff;
        }

        form {
            margin: 0;
        }

        select[name="status"] {
            padding: 6px 12px;
            border: 1px solid #ccc;
            border-radius: 6px;
            background: #f8fafc;
            font-size: 0.9rem;
            color: #333;
            cursor: pointer;
            outline: none;
            transition: all 0.3s ease;
        }

        select[name="status"]:hover {
            border-color: #2563eb;
            background: #eef4ff;
        }

        select[name="status"]:focus {
            border-color: #023e8a;
            box-shadow: 0 0 6px rgba(37, 99, 235, 0.4);
            background: #fff;
        }

        select[name="status"] option {
            padding: 10px;
            background: #fff;
            color: #333;
        }

        select[name="status"] option[value="ISSUED"] {
            color: #2563eb;
            font-weight: 600;
        }
        select[name="status"] option[value="RETURNED"] {
            color: #16a34a;
            font-weight: 600;
        }
        select[name="status"] option[value="OVERDUE"] {
            color: #dc2626;
            font-weight: 600;
        }
    </style>
</head>
<body>

<div class="header-container">
    <h2>Issue Records</h2>    
</div>
 
<table>
    <thead>
        <tr>
            <th>UserId</th>
            <th>BookId</th>
            <th>Issue Date</th>
            <th>Return Date</th>
            <th>Status</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="issue" items="${issuelist}">
            <tr>
                <td>${issue.userid}</td>
                <td>${issue.bookid}</td>
                <td>${issue.issueDate}</td>
                <td>${issue.returnDate}</td>
                <td>
                    <form action="returnservlet" method="post">
                        <input type="hidden" name="issueid" value="${issue.id}">
                        <input type="hidden" name="bookid" value="${issue.bookid}">

                        <select name="status" onchange="return confirmReturn(this)" data-prev="${issue.status}">
                            <option value="ISSUED"   ${issue.status eq 'ISSUED' ? 'selected' : ''}>Issued</option>
                            <option value="RETURNED" ${issue.status eq 'RETURNED' ? 'selected' : ''}>Returned</option>
                            <option value="OVERDUE"  ${issue.status eq 'OVERDUE' ? 'selected' : ''}>Overdue</option>
                        </select>
                    </form>
                </td> 
            </tr>
        </c:forEach>
    </tbody>
</table>

<script>
function confirmReturn(selectElement) {
    let previousValue = selectElement.getAttribute("data-prev") || "ISSUED";

    if (selectElement.value === "RETURNED") {
        let confirmed = confirm("Are you sure you want to mark this book as RETURNED?");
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
