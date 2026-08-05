<%@ page import="java.sql.*" %>

<%
    if(session.getAttribute("userName")==null){
        response.sendRedirect("login.jsp");
        return;
    }

    int userId=(Integer)session.getAttribute("userId");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>My Profile | AutoCareGo</title>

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

.navbar-brand{
    color:white !important;
    font-weight:bold;
}

.card{
    border:none;
    border-radius:15px;
}

.profile-icon{
    font-size:90px;
    color:#0d6efd;
}

.info{
    font-size:18px;
    margin-bottom:15px;
}

.info i{
    width:30px;
    color:#0d6efd;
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

<div class="row justify-content-center">

<div class="col-lg-7">

<div class="card shadow">

<div class="card-body text-center">

<i class="fa-solid fa-circle-user profile-icon"></i>

<h3 class="mt-3">

My Profile

</h3>

<hr>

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
"SELECT * FROM users WHERE user_id=?"
);

ps.setInt(1,userId);

rs=ps.executeQuery();

if(rs.next()){

%>

<div class="info">

<i class="fa-solid fa-user"></i>

<strong>Name :</strong>

<%=rs.getString("full_name")%>

</div>

<div class="info">

<i class="fa-solid fa-envelope"></i>

<strong>Email :</strong>

<%=rs.getString("email")%>

</div>

<div class="info">

<i class="fa-solid fa-phone"></i>

<strong>Phone :</strong>

<%=rs.getString("phone")%>

</div>

<div class="info">

<i class="fa-solid fa-calendar"></i>

<strong>Joined :</strong>

<%=rs.getTimestamp("created_at")%>

</div>

<%

}

}catch(Exception e){

out.println("<p class='text-danger'>"+e.getMessage()+"</p>");

}finally{

try{
if(rs!=null)rs.close();
if(ps!=null)ps.close();
if(con!=null)con.close();
}catch(Exception ex){}

}

%>

<hr>

<div class="d-grid gap-2">

<a href="editProfile.jsp"
class="btn btn-primary">

<i class="fa-solid fa-user-pen"></i>

Edit Profile

</a>

<a href="changePassword.jsp"
class="btn btn-warning">

<i class="fa-solid fa-key"></i>

Change Password

</a>

<a href="dashboard.jsp"
class="btn btn-secondary">

<i class="fa-solid fa-arrow-left"></i>

Back to Dashboard

</a>

</div>

</div>

</div>

</div>

</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>