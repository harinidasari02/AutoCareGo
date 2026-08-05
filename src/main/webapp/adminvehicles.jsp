<%@page import="java.util.List"%>
<%@page import="com.model.Vehicle"%>
<%@page import="com.dao.VehicleDAO"%>
<%@page import="com.dao.VehicleDAOImpl"%>

<%

if(session.getAttribute("admin")==null){
    response.sendRedirect("adminLogin.jsp");
    return;
}

VehicleDAO dao = new VehicleDAOImpl();

List<Vehicle> vehicles = dao.getAllVehicles();

%>


<!DOCTYPE html>
<html>
<head>

<title>All Vehicles</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

</head>

<body>

<div class="container mt-5">


<h2 class="text-center mb-4">

All Registered Vehicles

</h2>


<table class="table table-bordered table-striped">


<tr class="table-dark">

<th>Vehicle ID</th>
<th>User ID</th>
<th>Vehicle Number</th>
<th>Model</th>
<th>Type</th>
<th>Brand</th>
<th>Fuel</th>

</tr>


<%

for(Vehicle v : vehicles){

%>


<tr>

<td><%=v.getVehicleId()%></td>

<td><%=v.getUserId()%></td>

<td><%=v.getVehicleNumber()%></td>

<td><%=v.getVehicleModel()%></td>

<td><%=v.getVehicleType()%></td>

<td><%=v.getBrand()%></td>

<td><%=v.getFuelType()%></td>

</tr>


<%

}

%>


</table>


<a href="adminDashboard.jsp" class="btn btn-primary">

Back Dashboard

</a>


</div>


</body>
</html>