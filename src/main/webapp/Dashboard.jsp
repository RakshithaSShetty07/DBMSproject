 <%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
HttpSession session1 = request.getSession(false);

if(session1 == null || session1.getAttribute("user") == null){
    response.sendRedirect("Login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>

<style>
body{
    margin:0;
    font-family:Arial;
    background:#0f172a;
    color:white;
}

.header{
    display:flex;
    justify-content:space-between;
    padding:20px;
    background:#1e293b;
}

.menu a{
    color:white;
    margin-left:15px;
    text-decoration:none;
}
</style>
</head>

<body>

<div class="header">

    <div class="logo">
        🛒 E-Commerce Analytics
    </div>

    <div class="menu">

        <a href="Dashboard.jsp">Dashboard</a>
        <a href="Login.jsp">Login</a>
        <a href="LogoutServlet">Logout</a>

        <span style="margin-left:20px;">
            👤 <%= session1.getAttribute("user") %>
        </span>

    </div>

</div>

<h1 style="text-align:center;margin-top:50px;">
    Welcome to Dashboard
</h1>

</body>
</html>