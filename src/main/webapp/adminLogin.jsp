<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Admin Login | AutoCareGo</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>

body{
background:linear-gradient(135deg,#0d6efd,#6610f2);
height:100vh;
display:flex;
justify-content:center;
align-items:center;
font-family:Arial,Helvetica,sans-serif;
}

.card{
border:none;
border-radius:15px;
}

.card-header{
background:#0d6efd;
color:white;
text-align:center;
border-radius:15px 15px 0 0 !important;
}

.form-control{
height:45px;
}

.btn-login{
width:100%;
height:45px;
font-size:18px;
font-weight:bold;
}

</style>

</head>

<body>

<div class="container">

<div class="row justify-content-center">

<div class="col-lg-5">

<div class="card shadow-lg">

<div class="card-header">

<h2>

<i class="fa-solid fa-user-shield"></i>

Admin Login

</h2>

<p>AutoCareGo Administration</p>

</div>

<div class="card-body p-4">

<%
String error=(String)request.getAttribute("error");

if(error!=null){
%>

<div class="alert alert-danger">

<%=error%>

</div>

<%
}
%>

<form action="AdminLoginServlet" method="post">

<div class="mb-3">

<label class="form-label">
Email
</label>

<input
type="email"
name="email"
class="form-control"
placeholder="Enter Email"
required>

</div>

<div class="mb-4">

<label class="form-label">

Password

</label>

<input
type="password"
name="password"
class="form-control"
placeholder="Enter Password"
required>

</div>

<button
type="submit"
class="btn btn-primary btn-login">

<i class="fa-solid fa-right-to-bracket"></i>

Login

</button>

</form>

<hr>

<div class="text-center">

<a href="index.jsp"
class="btn btn-secondary">

Back to Home

</a>

</div>

</div>

</div>

</div>

</div>

</div>

</body>

</html>