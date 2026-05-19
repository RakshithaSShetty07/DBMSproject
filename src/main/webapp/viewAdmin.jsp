 <%@ page language="java" import="java.sql.*"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Admin</title>

<link rel="preconnect" href="https://fonts.googleapis.com">

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{

    font-family:'Poppins',sans-serif;

    background:
    linear-gradient(rgba(15,23,42,0.85),
    rgba(15,23,42,0.88)),

    url('https://images.unsplash.com/photo-1556740749-887f6717d7e4?q=80&w=1400');

    background-size:cover;
    background-position:center;

    min-height:100vh;

    padding:40px;
}

.container{

    width:90%;
    margin:auto;

    background:rgba(255,255,255,0.12);

    backdrop-filter:blur(14px);

    padding:40px;

    border-radius:25px;

    box-shadow:0 10px 30px rgba(0,0,0,0.4);
}

.title{

    text-align:center;

    color:white;

    font-size:45px;

    margin-bottom:35px;

    font-weight:700;
}

table{

    width:100%;

    border-collapse:collapse;

    overflow:hidden;

    border-radius:18px;

    background:white;
}

th{

    background:linear-gradient(135deg,#7e22ce,#9333ea);

    color:white;

    padding:18px;

    font-size:20px;
}

td{

    padding:16px;

    text-align:center;

    font-size:18px;

    border-bottom:1px solid #ddd;
}

tr:nth-child(even){

    background:#f8fafc;
}

tr:hover{

    background:#ede9fe;

    transition:0.3s;
}

.back-btn{

    display:inline-block;

    margin-top:30px;

    padding:14px 30px;

    background:linear-gradient(135deg,#2563eb,#3b82f6);

    color:white;

    text-decoration:none;

    border-radius:12px;

    font-size:18px;

    font-weight:600;
}

.back-btn:hover{

    transform:scale(1.05);

    transition:0.3s;
}

</style>

</head>

<body>

<div class="container">

<h1 class="title">
 Admin List
</h1>

<table>

<tr>
    <th>ID</th>
    <th>Admin Name</th>
    <th>Username</th>
    <th>Password</th>
</tr>

<%

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con =
    DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/zepto",
    "root",
    "yourpassword");

    Statement st = con.createStatement();

    ResultSet rs =
    st.executeQuery("select * from admin");

    while(rs.next()){

%>

<tr>

<td>
<%= rs.getInt("id") %>
</td>

<td>
<%= rs.getString("admin_name") %>
</td>

<td>
<%= rs.getString("username") %>
</td>

<td>
<%= rs.getString("password") %>
</td>

</tr>

<%

    }

    con.close();

}catch(Exception e){

%>

<tr>

<td colspan="4"
style="color:red;
font-size:22px;
padding:20px;">

Error :
<%= e.getMessage() %>

</td>

</tr>

<%
}
%>

</table>

<a href="index.jsp" class="back-btn">

Back To Dashboard

</a>

</div>

</body>
</html>