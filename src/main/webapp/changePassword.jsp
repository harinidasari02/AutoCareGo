<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
    if(session.getAttribute("userName")==null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Change Password | AutoCareGo</title>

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
    border-radius:15px 15px 0 0 !important;
}

.form-control{
    height:45px;
}

.btn-update{
    width:100%;
    height:45px;
    font-size:18px;
}

</style>

</head>

<body>

<nav class="navbar navbar-expand-lg">

<div class="container">

<a class="navbar-brand" href="dashboard.jsp">

<i class="fa-solid fa-car"></i>

AutoCareGo

</a>

<div class="ms-auto">

<a href="profile.jsp" class="btn btn-light">

Back

</a>

</div>

</div>

</nav>

<div class="container mt-5">

<div class="row justify-content-center">

<div class="col-lg-6">

<div class="card shadow">

<div class="card-header text-center">

<h3>

<i class="fa-solid fa-key"></i>

Change Password

</h3>

</div>

<div class="card-body">

<form action="ChangePasswordServlet"
method="post">

<div class="mb-3">

<label class="form-label">

Current Password

</label>

<div class="input-group">

<input
type="password"
name="oldPassword"
class="form-control"
required>


</div>

</div>

<div class="mb-3">

<label class="form-label">

New Password

</label>

<div class="input-group">

<input
type="password"
name="newPassword"

class="form-control"
required>



</div>

</div>

<div class="mb-3">

<label class="form-label">

Confirm New Password

</label>

<div class="input-group">

<input
type="password"
id="confirmPassword"
class="form-control"
required>



</div>

</div>

<div class="mb-3">

<button
type="submit"
class="btn btn-primary btn-update">

<i class="fa-solid fa-floppy-disk"></i>

Update Password

</button>

</div>

<div class="text-center">

<a href="profile.jsp"
class="btn btn-secondary">

Cancel

</a>

</div>

</form>

</div>

</div>

</div>

</div>

</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>