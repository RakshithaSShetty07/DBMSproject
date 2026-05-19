 <%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Sales</title>

<style>

body{
    font-family:Arial;
    background:linear-gradient(to right,#eef2ff,#dbeafe);
    padding:20px;
}

.container{
    max-width:1000px;
    margin:auto;
    background:white;
    padding:25px;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,0.2);
}

h2{
    text-align:center;
    color:#1e3a8a;
}

table{
    width:100%;
    border-collapse:collapse;
    margin-top:20px;
}

th{
    background:#1d4ed8;
    color:white;
    padding:12px;
}

td{
    padding:12px;
    text-align:center;
    border-bottom:1px solid #ddd;
}

tr:hover{
    background:#f1f5f9;
}

</style>

</head>

<body>

<div class="container">

<h2>Sales Report</h2>

<table>

<tr>
    <th>Sale ID</th>
    <th>Product Name</th>
    <th>Quantity</th>
    <th>Total Amount</th>
    <th>Sale Date</th>
</tr>

<%
ResultSet rs = (ResultSet) request.getAttribute("rs");

while(rs.next()){
%>

<tr>
    <td><%= rs.getInt("sale_id") %></td>
    <td><%= rs.getString("product_name") %></td>
    <td><%= rs.getInt("quantity") %></td>
    <td>₹ <%= rs.getDouble("total_amount") %></td>
    <td><%= rs.getDate("sale_date") %></td>
</tr>

<%
}
%>

</table>

</div>

</body>
</html>