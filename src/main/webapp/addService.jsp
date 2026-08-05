<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
    if(session.getAttribute("adminName")==null){
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Add Service | AutoCareGo</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>

body{
    background:#f4f7fc;
    font-family:Arial,Helvetica,sans-serif;
}

.navbar{
    background:#0d6efd;
}

.navbar-brand{
    color:white !important;
    font-weight:bold;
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

textarea{
    resize:none;
}

.btn-save{
    width:100%;
    height:45px;
    font-size:18px;
}

</style>

</head>

<body>

<nav class="navbar navbar-expand-lg">

<div class="container">

<a class="navbar-brand" href="adminDashboard.jsp">

<i class="fa-solid fa-user-shield"></i>

AutoCareGo Admin

</a>

<div class="ms-auto">

<a href="adminDashboard.jsp" class="btn btn-light">

Dashboard

</a>

</div>

</div>

</nav>

<div class="container mt-5">

<div class="row justify-content-center">

<div class="col-lg-6">

<div class="card shadow">

<div class="card-header">

<h3>

<i class="fa-solid fa-circle-plus"></i>

Add New Service

</h3>

</div>

<div class="card-body">

<form action="AddServiceServlet" method="post">

<div class="mb-3">

<label class="form-label">

Service Name

</label>

<input
type="text"
name="serviceName"
class="form-control"
placeholder="Enter Service Name"
required>

</div>

<div class="mb-3">

<label class="form-label">

Description

</label>

<textarea
name="description"
class="form-control"
rows="4"
placeholder="Enter Service Description"
required></textarea>

</div>

<div class="mb-3">

<label class="form-label">

Price (₹)

</label>

<input
type="number"
name="price"
class="form-control"
step="0.01"
min="0"
placeholder="Enter Service Price"
required>

</div>

<div class="mb-3">

<button
type="submit"
class="btn btn-primary btn-save">

<i class="fa-solid fa-floppy-disk"></i>

Save Service

</button>

</div>

<div class="text-center">

<a href="adminDashboard.jsp"
class="btn btn-secondary">

Back

</a>

</div>

</form>

</div>

</div>

</div>

</div>

</div>

</body>

</html>