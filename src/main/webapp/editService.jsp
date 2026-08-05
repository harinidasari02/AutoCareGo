<%@ page import="java.sql.*" %>

<%
    if(session.getAttribute("adminName")==null){
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    int categoryId=Integer.parseInt(request.getParameter("id"));
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Edit Service | AutoCareGo</title>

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

textarea{
    resize:none;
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

<a class="navbar-brand" href="adminDashboard.jsp">

<i class="fa-solid fa-user-shield"></i>

AutoCareGo Admin

</a>

<div class="ms-auto">

<a href="viewServices.jsp"
class="btn btn-light">

Back

</a>

</div>

</div>

</nav>

<div class="container mt-5">

<div class="row justify-content-center">

<div class="col-lg-7">

<div class="card shadow">

<div class="card-header text-center">

<h3>

<i class="fa-solid fa-pen-to-square"></i>

Edit Service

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
"SELECT * FROM services WHERE service_id=?"
);

ps.setInt(1,categoryId);

rs=ps.executeQuery();

if(rs.next()){

%>

<form action="UpdateServiceServlet" method="post">

<input
type="hidden"
name="categoryId"
value="<%=rs.getInt("service_id")%>">

<div class="mb-3">

<label class="form-label">

Service Name

</label>

<input
type="text"
name="serviceName"
class="form-control"
value="<%=rs.getString("name")%>"
required>

</div>

<div class="mb-3">

<label class="form-label">

Description

</label>

<textarea
name="description"
class="form-control"
rows="4"
required><%=rs.getString("description")%></textarea>

</div>

<div class="mb-3">

<label class="form-label">

Price (₹)

</label>

<input
type="number"
name="price"
class="form-control"
step="0.01"
min="0"
value="<%=rs.getDouble("price")%>"
required>

</div>

<div class="mb-3">

<button
type="submit"
class="btn btn-primary btn-update">

<i class="fa-solid fa-floppy-disk"></i>

Update Service

</button>

</div>

<div class="text-center">

<a href="viewServices.jsp"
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

</body>

</html>