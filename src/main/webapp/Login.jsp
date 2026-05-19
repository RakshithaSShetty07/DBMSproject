 <%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>

<style>
body{
    font-family:Arial;
    background:#0f172a;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

.login-box{
    width:350px;
    background:white;
    padding:40px;
    border-radius:20px;
    text-align:center;
}

input{
    width:100%;
    padding:12px;
    margin-bottom:20px;
    border-radius:10px;
    border:1px solid gray;
}

button{
    width:100%;
    padding:14px;
    border:none;
    border-radius:10px;
    background:#9333ea;
    color:white;
    font-size:18px;
}
</style>
</head>

<body>

<%
String logoutMsg = request.getParameter("logout");

if("success".equals(logoutMsg)){
%>
    <div style="
        position:absolute;
        top:20px;
        background:#22c55e;
        color:white;
        padding:12px 20px;
        border-radius:10px;
        font-weight:bold;
    ">
        ✅ Logout successful! Please login again.
    </div>
<%
}
%>

<div class="login-box">

<h1>Admin Login</h1>

<form action="LoginServlet" method="post">

<input type="text" name="username" placeholder="Enter Username" required>

<input type="password" name="password" placeholder="Enter Password" required>

<button type="submit">Login</button>

</form>

</div>

</body>
</html>