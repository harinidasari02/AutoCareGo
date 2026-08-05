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

<title>View Bookings | AutoCareGo</title>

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

<a href="adminDashboard.jsp"
class="btn btn-light">

Dashboard

</a>

</div>

</div>

</nav>

<div class="container mt-5">

<div class="card shadow">

<div class="card-header bg-primary text-white">

<h3>

<i class="fa-solid fa-calendar-check"></i>

All Bookings

</h3>

</div>

<div class="card-body">

<div class="table-responsive">

<table class="table table-bordered table-hover text-center">

<thead class="table-dark">

<tr>

<th>Booking ID</th>

<th>Customer</th>

<th>Vehicle No.</th>

<th>Service</th>

<th>Date</th>

<th>Time</th>

<th>Status</th>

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

String sql =
"SELECT b.booking_id, " +
"u.full_name, " +
"v.vehicle_number, " +
"s.name AS service_name, " +
"b.booking_date, " +
"b.booking_time, " +
"b.booking_status " +
"FROM bookings b " +
"JOIN vehicles v ON b.vehicle_id = v.vehicle_id " +
"JOIN users u ON v.user_id = u.user_id " +
"JOIN services s ON b.service_id = s.service_id " +
"ORDER BY b.booking_id DESC";

ps=con.prepareStatement(sql);

rs=ps.executeQuery();

while(rs.next()){
	while(rs.next()){
		%>

		<tr>

		<td><%=rs.getInt("booking_id")%></td>

		<td><%=rs.getString("full_name")%></td>

		<td><%=rs.getString("vehicle_number")%></td>

		<td><%=rs.getString("service_name")%></td>

		<td><%=rs.getDate("booking_date")%></td>

		<td><%=rs.getTime("booking_time")%></td>

		<td><%=rs.getString("booking_status")%></td>

		<td>

		<a href="updateBooking.jsp?id=<%=rs.getInt("booking_id")%>"
		class="btn btn-warning btn-sm">

		Update

		</a>

		</td>

		<td>

		<a href="DeleteBookingServlet?id=<%=rs.getInt("booking_id")%>"
		class="btn btn-danger btn-sm"
		onclick="return confirm('Delete this booking?');">

		Delete

		</a>

		</td>

		</tr>

		<%
		}

}

}catch(Exception e){

out.println("<tr>");

out.println("<td colspan='9' class='text-danger'>");

out.println(e.getMessage());

out.println("</td>");

out.println("</tr>");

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