 <!-- deleteProduct.jsp -->

<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>

<head>

<title>Delete Product</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial;
}

body{
background:#f4f4f4;
display:flex;
justify-content:center;
align-items:center;
height:100vh;
}

.container{
width:450px;
background:white;
padding:35px;
border-radius:20px;
box-shadow:0 5px 20px rgba(0,0,0,0.2);
}

h2{
text-align:center;
color:#dc2626;
margin-bottom:25px;
font-size:34px;
}

.success{
background:#d1fae5;
color:#065f46;
padding:12px;
border-radius:10px;
text-align:center;
margin-bottom:20px;
font-weight:bold;
}

.info{
background:#eff6ff;
padding:15px;
border-radius:10px;
margin-bottom:20px;
line-height:1.8;
font-size:15px;
}

input{
width:100%;
padding:14px;
border:1px solid #ccc;
border-radius:8px;
font-size:15px;
margin-bottom:20px;
}

button{
width:100%;
padding:15px;
background:#dc2626;
color:white;
border:none;
border-radius:10px;
font-size:17px;
cursor:pointer;
}

button:hover{
background:#b91c1c;
}

.backbtn{
background:#2563eb;
margin-top:15px;
}

.backbtn:hover{
background:#1d4ed8;
}

</style>

<script>

function confirmDelete(){

return confirm("Are you sure you want to delete this product?");
}

function fetchDetails(){

let id = document.getElementById("id").value;

if(id==""){
return;
}

window.location="deleteProduct.jsp?id="+id;
}

</script>

</head>

<body>

<div class="container">

<%
String msg = (String) request.getAttribute("msg");

if(msg != null){
%>

<div class="success">
<%= msg %>
</div>

<%
}

String id = request.getParameter("id");

String category="";
String name="";
String mrp="";
String discount="";
String quantity="";
String price="";
String weight="";

if(id != null){

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con =
DriverManager.getConnection(
"jdbc:mysql://localhost:3306/zepto",
"root",
"yourpassword"
);

PreparedStatement ps =
con.prepareStatement(
"SELECT * FROM products WHERE id=?"
);

ps.setInt(1,Integer.parseInt(id));

ResultSet rs = ps.executeQuery();

if(rs.next()){

category = rs.getString("Category");
name = rs.getString("name");
mrp = rs.getString("mrp");
discount = rs.getString("discountPercent");
quantity = rs.getString("availableQuantity");
price = rs.getString("discountedSellingPrice");
weight = rs.getString("weightInGms");

}

con.close();

}catch(Exception e){
out.println(e.getMessage());
}
}
%>

<form action="ProductServlet"
method="post"
onsubmit="return confirmDelete()">

<h2>Delete Product</h2>

<input type="hidden"
name="action"
value="delete">

<input type="number"
name="id"
id="id"
placeholder="Enter Product ID"
required
onchange="fetchDetails()"
value="<%= id != null ? id : "" %>">

<%
if(!name.equals("")){
%>

<div class="info">

<b>Category :</b> <%= category %><br><br>

<b>Name :</b> <%= name %><br><br>

<b>MRP :</b> &#8377; <%= mrp %><br><br>

<b>Discount % :</b> <%= discount %>%<br><br>

<b>Available Qty :</b> <%= quantity %><br><br>

<b>Price :</b> &#8377; <%= price %><br><br>

<b>Weight :</b> <%= weight %> g

</div>

<%
}
%>

<button type="submit">
Delete Product
</button>

</form>

<div style="text-align:center; margin-top:30px;">

<a href="index.jsp">

<button class="backbtn">

Back To Dashboard

</button>

</a>

</div>

</div>

</body>
</html>