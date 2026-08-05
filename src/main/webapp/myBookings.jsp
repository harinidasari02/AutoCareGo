<%@ page import="java.sql.*" %>

<%
    if(session.getAttribute("userName")==null){
        response.sendRedirect("login.jsp");
        return;
    }

    int userId = (Integer)session.getAttribute("userId");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>My Bookings | AutoCareGo</title>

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

.navbar-brand,
.nav-link{
    color:white !important;
    font-weight:bold;
}

.table{
    background:white;
}

.card{
    border:none;
    border-radius:15px;
}

.badge{
    font-size:14px;
    padding:8px 12px;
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

<a href="dashboard.jsp" class="btn btn-light">

Dashboard

</a>

</div>

</div>

</nav>

<div class="container mt-5">

<div class="card shadow">

<div class="card-header bg-primary text-white">

<h3>

<i class="fa-solid fa-list-check"></i>

My Bookings

</h3>

</div>

<div class="card-body">

<div class="table-responsive">

<table class="table table-bordered table-hover text-center align-middle">

<thead class="table-dark">

<tr>

<th>ID</th>

<th>Vehicle</th>

<th>Service</th>

<th>Date</th>

<th>Time</th>

<th>Status</th>

<th>Payment</th>

<th>Action</th>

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

String sql="SELECT b.booking_id,v.vehicle_number,s.name,"
+"b.booking_date,b.booking_time,b.booking_status,"
+"b.payment_status "
+"FROM bookings b "
+"JOIN vehicles v ON b.vehicle_id=v.vehicle_id "
+"JOIN services s ON b.service_id=s.service_id "
+"WHERE v.user_id=? "
+"ORDER BY b.booking_date DESC";

ps=con.prepareStatement(sql);

ps.setInt(1,userId);

rs=ps.executeQuery();

while(rs.next()){

String status=rs.getString("booking_status");
String payment=rs.getString("payment_status");

%>

<tr>

<td><%=rs.getInt("booking_id")%></td>

<td><%=rs.getString("vehicle_number")%></td>

<td><%=rs.getString("name")%></td>

<td><%=rs.getDate("booking_date")%></td>

<td><%=rs.getTime("booking_time")%></td>

<td>

<%

if(status.equals("BOOKED")){

%>

<span class="badge bg-warning text-dark">

BOOKED

</span>

<%

}else if(status.equals("COMPLETED")){

%>

<span class="badge bg-success">

COMPLETED

</span>

<%

}else{

%>

<span class="badge bg-danger">

CANCELLED

</span>

<%

}

%>

</td>

<td>

<%

if(payment.equals("PAID")){

%>

<span class="badge bg-success">

PAID

</span>

<%

}else{

%>

<span class="badge bg-secondary">

PENDING

</span>

<%

}

%>

</td>

<td>

<%

if(status.equals("BOOKED")){

%>

<a href="CancelBookingServlet?bookingId=<%=rs.getInt("booking_id")%>"
class="btn btn-danger btn-sm">

Cancel

</a>

<%

}else{

%>

<button class="btn btn-secondary btn-sm" disabled>

N/A

</button>

<%

}

%>

</td>

</tr>

<%

}

}catch(Exception e){

out.println("<tr><td colspan='8' class='text-danger'>"+e.getMessage()+"</td></tr>");

}finally{

try{
if(rs!=null)rs.close();
if(ps!=null)ps.close();
if(con!=null)con.close();
}catch(Exception ex){}

}

%>

</tbody>

</table>

</div>

<div class="text-center mt-3">

<a href="dashboard.jsp" class="btn btn-primary">

Back to Dashboard

</a>

</div>

</div>

</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>