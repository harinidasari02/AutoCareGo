<%@ page import="java.sql.*" %>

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

<title>View Vehicles | AutoCareGo</title>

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

.table{
    background:white;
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

<div class="card shadow">

<div class="card-header bg-primary text-white">

<h3>
<i class="fa-solid fa-car"></i>
Registered Vehicles
</h3>

</div>

<div class="card-body">

<div class="table-responsive">

<table class="table table-bordered table-hover text-center">

<thead class="table-dark">

<tr>

<th>Vehicle ID</th>
<th>Customer</th>
<th>Vehicle Number</th>
<th>Vehicle Model</th>
<th>Vehicle Type</th>
<th>Brand</th>
<th>Fuel Type</th>

</tr>

</thead>

<tbody>

<%

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/autocaregodb",
"root",
"root"
);

String sql=
"SELECT v.vehicle_id,u.full_name,v.vehicle_number,"+
"v.vehicle_model,v.vehicle_type,v.brand,v.fuel_type "+
"FROM vehicles v "+
"JOIN users u ON v.user_id=u.user_id "+
"ORDER BY v.vehicle_id DESC";

ps=con.prepareStatement(sql);

rs=ps.executeQuery();

while(rs.next()){

%>

<tr>

<td><%=rs.getInt("vehicle_id")%></td>

<td><%=rs.getString("full_name")%></td>

<td><%=rs.getString("vehicle_number")%></td>

<td><%=rs.getString("vehicle_model")%></td>

<td><%=rs.getString("vehicle_type")%></td>

<td><%=rs.getString("brand")%></td>

<td><%=rs.getString("fuel_type")%></td>

</tr>

<%

}

}catch(Exception e){

%>

<tr>
<td colspan="7" class="text-danger">
<%=e.getMessage()%>
</td>
</tr>

<%

}finally{

try{
if(rs!=null) rs.close();
if(ps!=null) ps.close();
if(con!=null) con.close();
}catch(Exception ex){}

}

%>

</tbody>

</table>

</div>

<div class="text-center mt-3">

<a href="adminDashboard.jsp" class="btn btn-secondary">
Back to Dashboard
</a>

</div>

</div>

</div>

</div>

</body>
</html>