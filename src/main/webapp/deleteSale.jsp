 <!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Sale</title>

<style>

body{
    margin:0;
    padding:0;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    font-family:Arial, sans-serif;
    background:linear-gradient(to right,#ff758c,#ff7eb3);
}

.container{
    width:420px;
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,0.2);
}

h2{
    text-align:center;
    color:#333;
    margin-bottom:25px;
}

label{
    font-weight:bold;
    color:#444;
}

input[type="number"],
input[type="text"]{
    width:100%;
    padding:12px;
    margin-top:6px;
    margin-bottom:18px;
    border:1px solid #ccc;
    border-radius:8px;
    font-size:15px;
    box-sizing:border-box;
}

input[readonly]{
    background:#f2f2f2;
}

input[type="number"]:focus{
    border-color:#ff758c;
    outline:none;
    box-shadow:0 0 5px rgba(255,117,140,0.5);
}

input[type="submit"]{
    width:100%;
    padding:12px;
    background:#ff4b6e;
    color:white;
    border:none;
    border-radius:8px;
    font-size:16px;
    cursor:pointer;
    transition:0.3s;
}

input[type="submit"]:hover{
    background:#e6395f;
}

.success{
    text-align:center;
    color:green;
    font-size:18px;
    font-weight:bold;
    margin-top:15px;
}

</style>

<script>

function fetchSaleDetails(){

    var saleId =
    document.getElementById("sale_id").value;

    if(saleId==""){
        return;
    }

    var xhr = new XMLHttpRequest();

    xhr.open(
    "GET",
    "FetchSaleServlet?sale_id=" + saleId,
    true);

    xhr.onload = function(){

        if(this.status == 200){

            var data = this.responseText.split(",");

            document.getElementById("product_name").value = data[0];
            document.getElementById("quantity").value = data[1];
            document.getElementById("total_amount").value = data[2];
            document.getElementById("sale_date").value = data[3];
        }
    };

    xhr.send();
}

function confirmDelete(){

    return confirm(
    "Are you sure you want to delete this sale?");
}

</script>

</head>

<body>

<div class="container">

<h2>Delete Sale</h2>

<form action="DeleteSale"
method="post"
onsubmit="return confirmDelete()">

<label>Sale ID</label>

<input type="number"
id="sale_id"
name="sale_id"
onkeyup="fetchSaleDetails()"
required>

<label>Product Name</label>

<input type="text"
id="product_name"
readonly>

<label>Quantity</label>

<input type="text"
id="quantity"
readonly>

<label>Total Amount</label>

<input type="text"
id="total_amount"
readonly>

<label>Sale Date</label>

<input type="text"
id="sale_date"
readonly>

<input type="submit"
value="Delete Sale">

</form>

<div class="success">

<%
String msg = request.getParameter("msg");

if(msg != null){
    out.println(msg);
}
%>

</div>

</div>

</body>
</html>