 <!-- viewProducts.jsp -->

<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>

<head>

<title>View Products</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial;
}

body{
background:#f4f4f4;
padding:40px;
}

.container{
width:95%;
margin:auto;
background:white;
padding:30px;
border-radius:20px;
box-shadow:0 5px 20px rgba(0,0,0,0.2);
overflow-x:auto;
}

h1{
text-align:center;
margin-bottom:30px;
color:#2563eb;
font-size:40px;
}

table{
width:100%;
border-collapse:collapse;
}

th{
background:#2563eb;
color:white;
padding:16px;
}

td{
padding:14px;
text-align:center;
border-bottom:1px solid #ddd;
}

tr:hover{
background:#eff6ff;
}

</style>

</head>

<body>

<div class="container">

<h1>All Products</h1>

<table>

<tr>

<th>ID</th>
<th>Category</th>
<th>Name</th>
<th>MRP</th>
<th>Discount %</th>
<th>Available Qty</th>
<th>Price</th>
<th>Weight</th>

</tr>

<%

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con =
DriverManager.getConnection(
"jdbc:mysql://localhost:3306/zepto",
"root",
"yourpassword");

Statement st =
con.createStatement();

ResultSet rs =
st.executeQuery("SELECT * FROM products");

while(rs.next()){

%>

<tr>

<td><%= rs.getInt("id") %></td>

<td><%= rs.getString("Category") %></td>

<td><%= rs.getString("name") %></td>

<td>&#8377; <%= rs.getDouble("mrp") %></td>

<td><%= rs.getDouble("discountPercent") %>%</td>

<td><%= rs.getInt("availableQuantity") %></td>

<td>&#8377; <%= rs.getDouble("discountedSellingPrice") %></td>

<td><%= rs.getInt("weightInGms") %> g</td>

</tr>

<%
}
con.close();
%>

</table>

</div>

</body>
<div style="text-align:center; margin-top:25px;">

<a href="index.jsp">

<button style="
padding:12px 25px;
background:#2563eb;
color:white;
border:none;
border-radius:10px;
font-size:16px;
cursor:pointer;
">

Back 

</button>

</a>

</div>
</html>