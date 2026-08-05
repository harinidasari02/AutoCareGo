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

<title>Edit Profile | AutoCareGo</title>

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

.card-header{
    background:#0d6efd;
    color:white;
    border-radius:15px 15px 0 0 !important;
}

.form-control{
    height:45px;
}

.btn-update{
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

<a href="profile.jsp" class="btn btn-light">

Back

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

<i class="fa-solid fa-user-pen"></i>

Edit Profile

</h3>

</div>

<div class="card-body">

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

<form action="ProfileServlet" method="post">

<input type="hidden"
name="userId"
value="<%=userId%>">

<div class="mb-3">

<label class="form-label">

Full Name

</label>

<input
type="text"
name="fullName"
class="form-control"
value="<%=rs.getString("full_name")%>"
required>

</div>

<div class="mb-3">

<label class="form-label">

Email

</label>

<input
type="email"
name="email"
class="form-control"
value="<%=rs.getString("email")%>"
required>

</div>

<div class="mb-3">

<label class="form-label">

Phone Number

</label>

<input
type="text"
name="phone"
class="form-control"
pattern="[0-9]{10}"
maxlength="10"
value="<%=rs.getString("phone")%>"
required>

</div>

<div class="mb-3">

<button
type="submit"
class="btn btn-primary btn-update">

<i class="fa-solid fa-floppy-disk"></i>

Update Profile

</button>

</div>

<div class="text-center">

<a href="profile.jsp"
class="btn btn-secondary">

Cancel

</a>

</div>

</form>

<%

}

}catch(Exception e){

out.println("<div class='alert alert-danger'>"+e.getMessage()+"</div>");

}finally{

try{
if(rs!=null) rs.close();
if(ps!=null) ps.close();
if(con!=null) con.close();
}catch(Exception ex){}

}

%>

</div>

</div>

</div>

</div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>