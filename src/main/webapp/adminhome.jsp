<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</head>
<style>
body {
    font-family: 'Segoe UI', Tahoma, sans-serif;
    margin: 0;
    padding: 0;
    color: #333;
    background: url('images/library.jpg') no-repeat center center fixed;
    background-size: cover;
}

  h1 {
     		position: relative;
            z-index: 1;
            margin-bottom:40px;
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
    box-shadow: 0 8px 20px rgba(0,0,0,0.2);
    width: 300px;
    text-align: center;
    padding: 20px;
    transition: all 0.3s ease-in-out;
}

.card:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 30px rgba(0,0,0,0.3);
}
.library-rules{
	display:flex;
	justify-content:center;
}
.rules-btn{
	background-color:black;
	color:#fff;
	font-weight:bold;
	padding:15px 0; 
	margin-top:40px;
	width:300px;
	border-radius:20px;	 
	border:none;outline:none;
}
 
.btn-custom{
	margin-bottom:10px;
}
.btn{
width:100%;
}
</style>
<body>
    <h1>Admin Dashboard</h1>
    
    <div class="container">
        <div class="row justify-content-evenly text-center">
     
             <div class="col-sm-3">
                <div class="card shadow-lg">
                    <div class="card-body">
                        <h5 class="card-title mb-4">👤 User Management</h5>
                        <a href="${pageContext.request.contextPath}/adminuserlist" class="btn btn-primary">View Users</a>
                    </div>
                </div>
            </div> 
             <div class="col-sm-3">
                <div class="card shadow-lg">
                    <div class="card-body">
                        <h5 class="card-title mb-4">📖 Book Management</h5>
                           <a href="addbook.jsp" class="btn btn-success btn-custom">Add Book</a>
             <a href="${pageContext.request.contextPath}/adminbooklist" class="btn btn-primary">View Book</a>               
                    </div>
                </div>
            </div>           
            <div class="col-sm-3">
                <div class="card shadow-lg">
                    <div class="card-body">
                        <h5 class="card-title mb-4">📑 Issue Records</h5>                        
                        <a href="${pageContext.request.contextPath}/adminissuelist" class="btn btn-primary">View Issues</a>                        
                    </div>
                </div>
            </div>
        </div>
    </div>
      <div class="library-rules">
    <button class="rules-btn  btn-dark" data-bs-toggle="modal" data-bs-target="#rulesModal">
        📜 View Library Rules & Regulations
    </button>
</div>
   
    <div class="modal fade" id="rulesModal" tabindex="-1" aria-labelledby="rulesModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="rulesModalLabel"><i class="fa-solid fa-scale-balanced"></i> Library Rules & Regulations</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item">📌 Books must be returned within <b>6 days</b> of issue.</li>
                        <li class="list-group-item">📌 Late returns will attract a fine of <b>₹10 per day</b>.</li>
                        <li class="list-group-item">📌 Users can issue a maximum of <b>3 books</b> at a time.</li>
                        <li class="list-group-item">📌 Damaged or lost books must be replaced by the borrower.</li>
                        <li class="list-group-item">📌 Silence must be maintained inside the library premises.</li>
                    </ul>
                </div>
                <div class="modal-footer">
                    <button class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>

</body>
</html>
