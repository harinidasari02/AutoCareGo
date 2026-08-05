
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>AutoCareGo - Vehicle Service Booking System</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>

body{
    font-family: Arial, sans-serif;
}

/* Navbar */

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
    font-weight:500;
}

/* Hero */

.hero{

    background:linear-gradient(rgba(0,0,0,.6),rgba(0,0,0,.6)),
    url("https://images.unsplash.com/photo-1486006920555-c77dcf18193c?w=1400");

    background-size:cover;
    background-position:center;

    color:white;

    height:90vh;

    display:flex;

    align-items:center;
}

.hero h1{

    font-size:55px;
    font-weight:bold;
}

.hero p{

    font-size:20px;
}

.btn-custom{

    padding:12px 30px;
    font-size:18px;
}

/* Cards */

.service-card{

    transition:.4s;
}

.service-card:hover{

    transform:translateY(-8px);
}

.icon{

    font-size:50px;
    color:#0d6efd;
}

/* Footer */

footer{

    background:#212529;
    color:white;
}

</style>

</head>

<body>

<!-- Navbar -->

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
    <a class="btn btn-danger ms-2"
       href="adminLogin.jsp">
        Admin Login
    </a>
</li>

<li class="nav-item">

<a class="nav-link" href="#">Home</a>

</li>

<li class="nav-item">

<a class="nav-link" href="#services">Services</a>

</li>

<li class="nav-item">

<a class="nav-link" href="#about">About</a>

</li>

<li class="nav-item">

<a class="btn btn-light ms-2"
href="login.jsp">

Login

</a>

</li>

<li class="nav-item">

<a class="btn btn-warning ms-2"
href="register.jsp">

Register

</a>

</li>

</ul>

</div>

</div>

</nav>

<!-- Hero -->

<section class="hero">

<div class="container">

<div class="row">

<div class="col-lg-7">

<h1>Book Your Vehicle Service Online</h1>

<p class="mt-4">

Schedule your vehicle service in just a few clicks.
Choose your preferred service, date, and time slot without waiting in long queues.

</p>

<a href="register.jsp"
class="btn btn-warning btn-custom mt-3">

Book Now

</a>

</div>

</div>

</div>

</section>

<!-- Services -->

<section class="container py-5"
id="services">

<h2 class="text-center mb-5">

Our Services

</h2>

<div class="row g-4">

<div class="col-md-4">

<div class="card shadow service-card">

<div class="card-body text-center">

<i class="fa-solid fa-oil-can icon"></i>

<h4 class="mt-3">

Basic Service

</h4>

<p>

Oil change, filter cleaning and vehicle inspection.

</p>

</div>

</div>

</div>

<div class="col-md-4">

<div class="card shadow service-card">

<div class="card-body text-center">

<i class="fa-solid fa-screwdriver-wrench icon"></i>

<h4 class="mt-3">

Full Service

</h4>

<p>

Complete vehicle maintenance with premium support.

</p>

</div>

</div>

</div>

<div class="col-md-4">

<div class="card shadow service-card">

<div class="card-body text-center">

<i class="fa-solid fa-snowflake icon"></i>

<h4 class="mt-3">

AC Service

</h4>

<p>

Professional cooling system inspection and gas refill.

</p>

</div>

</div>

</div>

</div>

</section>

<!-- About -->

<section class="bg-light py-5"
id="about">

<div class="container">

<h2 class="text-center mb-5">

Why Choose AutoCareGo?

</h2>

<div class="row text-center">

<div class="col-md-4">

<h4>

<i class="fa-solid fa-clock text-primary"></i>

Easy Booking

</h4>

<p>

Book your service anytime from anywhere.

</p>

</div>

<div class="col-md-4">

<h4>

<i class="fa-solid fa-user-shield text-primary"></i>

Trusted Service

</h4>

<p>

Experienced technicians with quality service.

</p>

</div>

<div class="col-md-4">

<h4>

<i class="fa-solid fa-calendar-check text-primary"></i>

Instant Confirmation

</h4>

<p>

Receive booking confirmation immediately.

</p>

</div>

</div>

</div>

</section>

<!-- Footer -->

<footer class="py-4">

<div class="container text-center">

<h5>

AutoCareGo

</h5>

<p>

Vehicle Service Booking System

</p>

<p>

© 2026 All Rights Reserved

</p>

</div>

</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>