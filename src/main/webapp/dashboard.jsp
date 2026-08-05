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

<title>Dashboard | AutoCareGo</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>

body{
    background:#f5f7fa;
    font-family:Arial,Helvetica,sans-serif;
}

.navbar{
    background:#0d6efd;
}

.navbar-brand{
    color:white;
    font-weight:bold;
}

.navbar-brand:hover{
    color:white;
}

.nav-link{
    color:white !important;
}

.hero{

    background:linear-gradient(90deg,#0d6efd,#6610f2);

    color:white;

    padding:40px;

    border-radius:15px;

    margin-top:25px;
}

.card{

    border:none;

    border-radius:15px;

    transition:.3s;
}

.card:hover{

    transform:translateY(-8px);

    box-shadow:0 8px 20px rgba(0,0,0,.2);
}

.icon{

    font-size:55px;

    color:#0d6efd;
}

footer{

    margin-top:40px;

    background:#212529;

    color:white;

    padding:20px;
}

</style>

</head>

<body>

<nav class="navbar navbar-expand-lg">

<div class="container">

<a class="navbar-brand" href="#">

<i class="fa-solid fa-car"></i>

AutoCareGo

</a>

<button class="navbar-toggler bg-light"
type="button"
data-bs-toggle="collapse"
data-bs-target="#menu">

<span class="navbar-toggler-icon"></span>

</button>

<div class="collapse navbar-collapse"
id="menu">

<ul class="navbar-nav ms-auto">

<li class="nav-item">

<a class="nav-link"
href="dashboard.jsp">

Home

</a>

</li>

<li class="nav-item">

<a class="nav-link"
href="service.jsp">

Services

</a>

</li>

<li class="nav-item">

<a class="nav-link"
href="myBookings.jsp">

My Bookings

</a>

</li>

<li class="nav-item">

<a class="nav-link"
href="profile.jsp">

Profile

</a>

</li>

<li class="nav-item">

<a class="btn btn-warning ms-3"
href="LogoutServlet">

Logout

</a>

</li>

</ul>

</div>

</div>

</nav>

<div class="container">

<div class="hero">

<h2>

Welcome,

<%= session.getAttribute("userName") %>

👋

</h2>

<p>

Book your vehicle service quickly and manage all your appointments in one place.

</p>

</div>

<div class="row mt-4 g-4">

<div class="col-md-4">

<div class="card shadow p-4 text-center">

<i class="fa-solid fa-car-side icon"></i>

<h4 class="mt-3">

Add Vehicle

</h4>

<p>

Register your vehicle details.

</p>

<a href="addVehicle.jsp"
class="btn btn-primary">

Open

</a>
<a href="addVehicle.jsp" class="btn btn-primary">
    Add Vehicle
</a>

</div>

</div>

<div class="col-md-4">

<div class="card shadow p-4 text-center">

<i class="fa-solid fa-screwdriver-wrench icon"></i>

<h4 class="mt-3">

Services

</h4>

<p>

Browse available vehicle services.

</p>

<a href="service.jsp"
class="btn btn-success">

View

</a>

</div>

</div>

<div class="col-md-4">

<div class="card shadow p-4 text-center">

<i class="fa-solid fa-calendar-check icon"></i>

<h4 class="mt-3">

Book Service

</h4>

<p>

Reserve a service slot.

</p>

<a href="service.jsp"
class="btn btn-warning">

Book Now

</a>

</div>

</div>

<div class="col-md-4">

<div class="card shadow p-4 text-center">

<i class="fa-solid fa-list-check icon"></i>

<h4 class="mt-3">

My Bookings

</h4>

<p>

View or cancel your bookings.

</p>

<a href="myBookings.jsp"
class="btn btn-info text-white">

View

</a>

</div>

</div>

<div class="col-md-4">

<div class="card shadow p-4 text-center">

<i class="fa-solid fa-user icon"></i>

<h4 class="mt-3">

My Profile

</h4>

<p>

Update your account information.

</p>

<a href="profile.jsp"
class="btn btn-secondary">

Profile

</a>

</div>

</div>

<div class="col-md-4">

<div class="card shadow p-4 text-center">

<i class="fa-solid fa-right-from-bracket icon"></i>

<h4 class="mt-3">

Logout

</h4>

<p>

Securely logout from your account.

</p>

<a href="LogoutServlet"
class="btn btn-danger">

Logout

</a>

</div>

</div>

</div>

</div>

<footer class="text-center">

<p>

© 2026 AutoCareGo | Vehicle Service Booking System

</p>

</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>