 <!-- updateProduct.jsp -->

<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>

<head>

<title>Update Product</title>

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
width:430px;
background:white;
padding:35px;
border-radius:20px;
box-shadow:0 5px 20px rgba(0,0,0,0.2);
}

h2{
text-align:center;
margin-bottom:25px;
color:#f59e0b;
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
background:#f59e0b;
color:white;
border:none;
border-radius:10px;
font-size:17px;
cursor:pointer;
}

button:hover{
background:#d97706;
}

</style>

<script>

function fetchDetails(){

let id = document.getElementById("id").value;

if(id==""){
return;
}

window.location="updateProduct.jsp?id="+id;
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

String quantity="";
String price="";

String id = request.getParameter("id");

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
"SELECT availableQuantity, discountedSellingPrice FROM products WHERE id=?"
);

ps.setInt(1,Integer.parseInt(id));

ResultSet rs = ps.executeQuery();

if(rs.next()){

quantity = rs.getString("availableQuantity");
price = rs.getString("discountedSellingPrice");

}

con.close();

}catch(Exception e){
out.println(e.getMessage());
}
}
%>

<form action="ProductServlet" method="post">

<h2>Update Product</h2>

<input type="hidden" name="action" value="update">

<input type="number"
name="id"
id="id"
placeholder="Enter Product ID"
required
onchange="fetchDetails()"
value="<%= id != null ? id : "" %>">

<input type="number"
name="availableQuantity"
placeholder="Available Quantity"
required
value="<%= quantity %>">

<input type="number"
step="0.01"
name="discountedSellingPrice"
placeholder="Selling Price"
required
value="<%= price %>">

<button type="submit">
Update Product
</button>

 <button type="button" onclick="window.location.href='index.jsp'" style="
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

</form>

</div>
<%
if(msg != null){
%>

<div style="text-align:center; margin-top:20px;">

<a href="index.jsp">

 

</a>

</div>

<%
}
%>
 
</body>
 
</html>