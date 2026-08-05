<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
    if(session.getAttribute("userId")==null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Add Vehicle | AutoCareGo</title>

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

.navbar-brand,
.nav-link{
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

.form-control,
.form-select{
    height:45px;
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

<a class="navbar-brand" href="dashboard.jsp">

<i class="fa-solid fa-car"></i>

AutoCareGo

</a>

<div class="ms-auto">

<a href="dashboard.jsp"
class="btn btn-light">

Dashboard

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

<i class="fa-solid fa-car-side"></i>

Add Vehicle

</h3>

</div>

<div class="card-body">

<form action="VehicleServlet" method="post">

<div class="mb-3">

<label class="form-label">

Vehicle Number

</label>

<input
type="text"
name="vehicleNumber"
class="form-control"
placeholder="Example: AP39AB1234"
required>

</div>

<div class="mb-3">

<label class="form-label">

Vehicle Model

</label>

<input
type="text"
name="vehicleModel"
class="form-control"
placeholder="Example: Swift, Activa 6G"
required>

</div>

<div class="mb-3">

<label class="form-label">

Vehicle Type

</label>

<select
name="vehicleType"
class="form-select"
required>

<option value="">Select</option>

<option value="Bike">Bike</option>

<option value="Car">Car</option>

</select>

</div>

<div class="mb-3">

<label class="form-label">

Brand

</label>

<input
type="text"
name="brand"
class="form-control"
placeholder="Example: Honda, Maruti"
required>

</div>

<div class="mb-3">

<label class="form-label">

Fuel Type

</label>

<select
name="fuelType"
class="form-select"
required>

<option value="">Select</option>

<option>Petrol</option>

<option>Diesel</option>

<option>Electric</option>

<option>CNG</option>

</select>

</div>

<div class="mb-3">

<button
type="submit"
class="btn btn-primary btn-save">

<i class="fa-solid fa-floppy-disk"></i>

Save Vehicle

</button>

</div>

<div class="text-center">

<a href="dashboard.jsp"
class="btn btn-secondary">

Back to Dashboard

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