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

<title>View Services | AutoCareGo</title>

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

<a href="addService.jsp" class="btn btn-success me-2">
Add Service
</a>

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
<i class="fa-solid fa-screwdriver-wrench"></i>
Manage Services
</h3>

</div>

<div class="card-body">

<div class="table-responsive">

<table class="table table-bordered table-hover text-center">

<thead class="table-dark">

<tr>
<th>Service ID</th>
<th>Service Name</th>
<th>Description</th>
<th>Price</th>
<th>Edit</th>
<th>Delete</th>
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

ps=con.prepareStatement(
"SELECT * FROM services ORDER BY service_id"
);

rs=ps.executeQuery();

while(rs.next()){

%>

<tr>

<td><%=rs.getInt("service_id")%></td>

<td><%=rs.getString("name")%></td>

<td><%=rs.getString("description")%></td>

<td>₹ <%=rs.getDouble("price")%></td>

<td>

<a href="editService.jsp?id=<%=rs.getInt("service_id")%>"
class="btn btn-warning btn-sm">

Edit

</a>

</td>

<td>

<a href="DeleteServiceServlet?id=<%=rs.getInt("service_id")%>"
class="btn btn-danger btn-sm"
onclick="return confirm('Are you sure you want to delete this service?');">

Delete

</a>

</td>

</tr>

<%

}

}catch(Exception e){

%>

<tr>

<td colspan="6" class="text-danger">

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

<a href="adminDashboard.jsp"
class="btn btn-secondary">

Back to Dashboard

</a>

</div>

</div>

</div>

</div>

</body>

</html>