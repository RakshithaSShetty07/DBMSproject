 <!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Sale</title>

<style>

body{
    margin:0;
    padding:0;
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #4facfe, #00f2fe);
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

.container{
    width:400px;
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 4px 15px rgba(0,0,0,0.2);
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

input[type="text"],
input[type="number"],
input[type="date"]{
    width:100%;
    padding:10px;
    margin-top:6px;
    margin-bottom:18px;
    border:1px solid #ccc;
    border-radius:8px;
    font-size:15px;
    box-sizing:border-box;
}

input[type="text"]:focus,
input[type="number"]:focus,
input[type="date"]:focus{
    border-color:#4facfe;
    outline:none;
    box-shadow:0 0 5px rgba(79,172,254,0.5);
}

input[type="submit"]{
    width:100%;
    background:#4facfe;
    color:white;
    border:none;
    padding:12px;
    font-size:16px;
    border-radius:8px;
    cursor:pointer;
    transition:0.3s;
}

input[type="submit"]:hover{
    background:#007bff;
}

</style>

</head>

<body>

<div class="container">

<h2>Add Sale</h2>

<form action="AddSale" method="post">

<label>Product Name</label>
<input type="text" name="product_name" required>

<label>Quantity</label>
<input type="number" name="quantity" required>

<label>Total Amount</label>
<input type="number" step="0.01"
name="total_amount" required>

<label>Sale Date</label>
<input type="date" name="sale_date" required>

<input type="submit" value="Add Sale">

</form>

</div>

</body>
</html>