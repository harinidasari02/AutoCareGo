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

<title>Admin Dashboard | AutoCareGo</title>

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
    transition:0.3s;
}

.card:hover{
    transform:translateY(-5px);
}

.icon{
    font-size:55px;
    color:#0d6efd;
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

<a href="AdminLogoutServlet"
class="btn btn-danger">

Logout

</a>

</div>

</div>

</nav>

<div class="container mt-5">

<div class="p-4 bg-primary text-white rounded shadow">

<h2>

Welcome,
<%=session.getAttribute("adminName")%>

</h2>

<p>

Manage users, services and bookings from one place.

</p>

</div>

<div class="row mt-4 g-4">

<div class="col-md-4">

<div class="card shadow text-center p-4">

<i class="fa-solid fa-users icon"></i>

<h4 class="mt-3">

Manage Users

</h4>

<p>

View registered users.

</p>

<a href="viewUsers.jsp"
class="btn btn-primary">

Open

</a>

</div>

</div>

<div class="col-md-4">

<div class="card shadow text-center p-4">

<i class="fa-solid fa-screwdriver-wrench icon"></i>

<h4 class="mt-3">

Manage Services

</h4>

<p>

Add, edit and remove services.

</p>

<a href="viewServices.jsp"
class="btn btn-success">

Open

</a>

</div>

</div>

<div class="col-md-4">

<div class="card shadow text-center p-4">

<i class="fa-solid fa-calendar-check icon"></i>

<h4 class="mt-3">

View Bookings

</h4>

<p>

Check all customer bookings.

</p>

<a href="viewBookings.jsp"
class="btn btn-warning">

Open

</a>

</div>

</div>

<div class="col-md-4">

<div class="card shadow text-center p-4">

<i class="fa-solid fa-circle-plus icon"></i>

<h4 class="mt-3">

Add Service

</h4>

<p>

Create a new service.

</p>

<a href="addService.jsp"
class="btn btn-info text-white">

Add

</a>

</div>

</div>

<div class="col-md-4">

<div class="card shadow text-center p-4">

<i class="fa-solid fa-car icon"></i>

<h4 class="mt-3">

Vehicles

</h4>

<p>

View registered vehicles.

</p>

<a href="viewVehicles.jsp"
class="btn btn-secondary">

View

</a>

</div>

</div>


<div class="col-md-4">

<div class="card shadow text-center p-4">

<i class="fa-solid fa-right-from-bracket icon"></i>

<h4 class="mt-3">

Logout

</h4>

<p>

Sign out from admin panel.

</p>

<a href="AdminLogoutServlet"
class="btn btn-danger">

Logout

</a>

</div>

</div>

</div>

</div>

</body>

</html>