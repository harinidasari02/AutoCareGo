<%@ page import="java.sql.*" %>

<%
    if(session.getAttribute("userName")==null){
        response.sendRedirect("login.jsp");
        return;
    }

String serviceIdParam = request.getParameter("serviceId");

if(serviceIdParam == null){
    response.sendRedirect("service.jsp");
    return;
}

int serviceId = Integer.parseInt(serviceIdParam);
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Book Service | AutoCareGo</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>

body{
    background:#f5f7fa;
    font-family:Arial,Helvetica,sans-serif;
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

.btn-book{
    width:100%;
    height:45px;
    font-size:18px;
}

</style>

</head>

<body>

<div class="container mt-5">

<div class="row justify-content-center">

<div class="col-lg-7">

<div class="card shadow">

<div class="card-header text-center">

<h3>

<i class="fa-solid fa-calendar-check"></i>

Book Vehicle Service

</h3>

</div>

<div class="card-body">

<form action="BookingServlet" method="post">

<input type="hidden"
name="serviceId"
value="<%=serviceId%>">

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
"SELECT * FROM services WHERE service_id=?"
);

ps.setInt(1,serviceId);

rs=ps.executeQuery();

if(rs.next()){

%>

<div class="mb-3">

<label class="form-label">

Selected Service

</label>

<input
type="text"
class="form-control"
value="<%=rs.getString("name")%>"
readonly>

</div>

<div class="mb-3">

<label class="form-label">

Price

</label>

<input
type="text"
class="form-control"
value="₹ <%=rs.getDouble("price")%>"
readonly>

</div>

<%

}

rs.close();
ps.close();

%>

<div class="mb-3">

<label class="form-label">

Select Vehicle

</label>

<select
name="vehicleId"
class="form-select"
required>

<option value="">Choose Vehicle</option>

<%

int userId=(Integer)session.getAttribute("userId");

ps=con.prepareStatement(
"SELECT * FROM vehicles WHERE user_id=?"
);

ps.setInt(1,userId);

rs=ps.executeQuery();

while(rs.next()){

%>

<option value="<%=rs.getInt("vehicle_id")%>">

<%=rs.getString("vehicle_number")%>
-
<%=rs.getString("brand")%>
(
<%=rs.getString("vehicle_model")%>
)

</option>

<%

}

}catch(Exception e){

out.println(e);

}

%>

</select>

</div>

<div class="mb-3">

<label class="form-label">

Booking Date

</label>

<input
type="date"
name="bookingDate"
class="form-control"
required>

</div>

<div class="mb-3">

<label class="form-label">

Booking Time

</label>

<select
name="bookingTime"
class="form-select"
required>

<option value="">Select Time Slot</option>

<option>09:00:00</option>
<option>10:00:00</option>
<option>11:00:00</option>
<option>12:00:00</option>
<option>02:00:00</option>
<option>03:00:00</option>
<option>04:00:00</option>

</select>

</div>

<div class="mb-3">

<button
type="submit"
class="btn btn-success btn-book">

<i class="fa-solid fa-check"></i>

Confirm Booking

</button>

</div>

<div class="text-center">

<a href="services.jsp"
class="btn btn-secondary">

Back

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