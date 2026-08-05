<%@ page import="java.sql.*" %>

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

<title>Services | AutoCareGo</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>

body{
    background:#f4f7fb;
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
    transition:.3s;
}

.card:hover{
    transform:translateY(-8px);
    box-shadow:0 10px 20px rgba(0,0,0,.15);
}

.price{
    color:#198754;
    font-size:22px;
    font-weight:bold;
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

<h2 class="text-center mb-4">
Available Services
</h2>

<div class="row">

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

    ps=con.prepareStatement("SELECT * FROM services");

    rs=ps.executeQuery();

    while(rs.next()){

%>

<div class="col-md-4 mb-4">

<div class="card shadow h-100">

<div class="card-body text-center">

<i class="fa-solid fa-screwdriver-wrench fa-3x text-primary mb-3"></i>

<h4>
<%=rs.getString("name")%>
</h4>

<p>
<%=rs.getString("description")%>
</p>

<p class="price">
₹ <%=rs.getDouble("price")%>
</p>

<a href="bookService.jsp?serviceId=<%=rs.getInt("service_id")%>"
class="btn btn-primary">
Book Now
</a>

</div>

</div>

</div>

<%

    }

}catch(Exception e){

%>

<div class="col-12">
<div class="alert alert-danger">
<%=e.getMessage()%>
</div>
</div>

<%

}finally{

    try{
        if(rs!=null) rs.close();
        if(ps!=null) ps.close();
        if(con!=null) con.close();
    }catch(Exception ex){}

}

%>

</div>

<div class="text-center mt-4">

<a href="dashboard.jsp" class="btn btn-secondary">
Back
</a>

</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>