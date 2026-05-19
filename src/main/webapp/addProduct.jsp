 <!-- addProduct.jsp -->

<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>

<title>Add Product</title>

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
min-height:100vh;
}

.container{
width:430px;
background:white;
padding:35px;
border-radius:20px;
box-shadow:0 5px 20px rgba(0,0,0,0.2);
}

h2{
text-align:center;
margin-bottom:15px;
color:#000;
font-size:38px;
}

.nextid{
text-align:center;
color:#6a1b9a;
font-size:24px;
font-weight:bold;
margin-bottom:20px;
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

input{
width:100%;
padding:14px;
margin-top:14px;
border:1px solid #ccc;
border-radius:8px;
font-size:15px;
}

button{
width:100%;
padding:15px;
margin-top:20px;
background:#7e22ce;
color:white;
border:none;
border-radius:10px;
font-size:17px;
cursor:pointer;
}

button:hover{
background:#5b12a8;
}

</style>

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
%>

<form action="ProductServlet" method="post">

<h2>Add Product</h2>

<%
int nextId = 1;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con =
DriverManager.getConnection(
"jdbc:mysql://localhost:3306/zepto",
"root",
"yourpassword"
);

Statement st = con.createStatement();

ResultSet rs =
st.executeQuery(
"SELECT IFNULL(MAX(id)+1,1) AS nextId FROM products"
);

if(rs.next()){
nextId = rs.getInt("nextId");
}

con.close();

}catch(Exception e){
out.println(e.getMessage());
}
%>

<div class="nextid">
 Product ID : <%= nextId %>
</div>

<input type="hidden" name="action" value="add">

<input type="text" name="Category" placeholder="Category" required>

<input type="text" name="name" placeholder="Product Name" required>

<input type="number" step="0.01" name="mrp" placeholder="MRP" required>

<input type="number" step="0.01" name="discountPercent" placeholder="Discount Percent" required>

<input type="number" name="availableQuantity" placeholder="Available Quantity" required>

<input type="number" step="0.01" name="discountedSellingPrice" placeholder="Selling Price" required>

<input type="number" name="weightInGms" placeholder="Weight In Grams" required>

<input type="number" name="quantity" placeholder="Quantity Sold" required>
 <button type="submit">
Add Product
</button>

<a href="index.jsp">

<button type="button" style="
width:100%;
padding:15px;
margin-top:20px;
background:#2563eb;
color:white;
border:none;
border-radius:10px;
font-size:17px;
cursor:pointer;
">

Back To Dashboard

</button>

</a>

</form>

</div>

</body>
</html>