<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Login | AutoCareGo</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>

body{
    margin:0;
    padding:0;
    font-family:Arial, Helvetica, sans-serif;
    background:linear-gradient(135deg,#0d6efd,#6610f2);
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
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

a{
    text-decoration:none;
}

</style>

</head>

<body>

<div class="container">

<div class="row justify-content-center">

<div class="col-lg-5 col-md-7 col-sm-10">

<div class="card shadow-lg">

<div class="card-header">

<h2>

<i class="fa-solid fa-car"></i>

AutoCareGo

</h2>

<p>User Login</p>

</div>

<div class="card-body p-4">

<form action="LoginServlet" method="post">

<div class="mb-3">

<label class="form-label">

Email

</label>

<div class="input-group">

<span class="input-group-text">

<i class="fa-solid fa-envelope"></i>

</span>

<input
type="email"
name="email"
class="form-control"
placeholder="Enter Email"
required>

</div>

</div>

<div class="mb-3">

<label class="form-label">

Password

</label>

<div class="input-group">

<span class="input-group-text">

<i class="fa-solid fa-lock"></i>

</span>

<input
type="password"
name="password"
id="password"
class="form-control"
placeholder="Enter Password"
required>



</div>

</div>

<div class="mb-3 form-check">

<input
type="checkbox"
class="form-check-input"
id="remember">

<label
class="form-check-label"
for="remember">

Remember Me

</label>

</div>

<div class="mb-3">

<button
type="submit"
class="btn btn-primary btn-login">

<i class="fa-solid fa-right-to-bracket"></i>

Login

</button>

</div>

<div class="text-center">

Don't have an account?

<a href="register.jsp">

Register Here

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