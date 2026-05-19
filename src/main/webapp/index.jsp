 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%@ page import="javax.servlet.http.HttpSession" %>
<%
HttpSession session1 = request.getSession(false);

// if not logged in → send to login page
if(session1 == null || session1.getAttribute("user") == null){
    response.sendRedirect("Login.jsp");
    return;
}
%>

 
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>E-Commerce Sales & Product Analytics</title>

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

    background-image:
    linear-gradient(rgba(15,23,42,0.75),
    rgba(15,23,42,0.82)),

    url('https://images.unsplash.com/photo-1556740749-887f6717d7e4?q=80&w=1400');

    background-size:cover;
    background-position:center;
    background-attachment:fixed;

    min-height:100vh;
}

/* HEADER */

.header{
    width:100%;
    padding:25px 50px;

    display:flex;
    justify-content:space-between;
    align-items:center;

    background:rgba(255,255,255,0.08);

    backdrop-filter:blur(12px);

    border-bottom:1px solid rgba(255,255,255,0.15);
}

.logo{
    color:white;
    font-size:34px;
    font-weight:700;
}

.logo span{
    color:#c084fc;
}

.menu{
    color:white;
    display:flex;
    gap:30px;
    font-size:17px;
}

/* MAIN */

.main{
    width:90%;
    margin:50px auto;

    display:grid;
    grid-template-columns:1fr 1fr;

    gap:40px;
    align-items:start;
}

/* LEFT */

.left{
    color:white;
}

.left h1{
    font-size:65px;
    line-height:1.2;
    margin-bottom:20px;
}

.left h1 span{
    color:#c084fc;
}

.left p{
    font-size:20px;
    line-height:1.8;
    color:#e2e8f0;
    margin-bottom:35px;
}

.stats{
    display:flex;
    gap:25px;
}

.stat-card{
    background:rgba(255,255,255,0.1);

    backdrop-filter:blur(12px);

    padding:22px;

    border-radius:18px;

    width:170px;

    text-align:center;

    border:1px solid rgba(255,255,255,0.15);

    transition:0.3s;
}

.stat-card:hover{
    transform:translateY(-8px);
}

.stat-card h2{
    color:#c084fc;
    font-size:34px;
}

.stat-card p{
    font-size:15px;
    margin-top:8px;
}

/* DASHBOARD */

.dashboard{
    background:rgba(255,255,255,0.12);

    backdrop-filter:blur(16px);

    border:1px solid rgba(255,255,255,0.15);

    border-radius:30px;

    padding:40px;

    box-shadow:0 10px 35px rgba(0,0,0,0.4);

    max-height:950px;
    overflow-y:auto;
}

.dashboard-title{
    text-align:center;
    color:white;
    font-size:34px;
    margin-bottom:35px;
}

.card{
    margin-bottom:28px;
}

button{
    width:100%;
    padding:18px;

    border:none;

    border-radius:16px;

    background:linear-gradient(135deg,#7e22ce,#9333ea);

    color:white;

    font-size:18px;
    font-weight:600;

    cursor:pointer;

    transition:0.3s;
}

button:hover{
    transform:scale(1.03);

    box-shadow:0 8px 20px rgba(147,51,234,0.4);
}

input[type="text"]{
    width:100%;
    padding:16px;

    border:none;

    border-radius:14px;

    margin-bottom:15px;

    font-size:16px;

    background:rgba(255,255,255,0.9);
}

/* FEATURES */

.features{
    width:90%;
    margin:20px auto 60px;

    display:grid;
    grid-template-columns:repeat(4,1fr);

    gap:25px;
}

.feature-box{
    background:rgba(255,255,255,0.12);

    backdrop-filter:blur(14px);

    border:1px solid rgba(255,255,255,0.15);

    border-radius:22px;

    padding:30px;

    text-align:center;

    color:white;

    transition:0.3s;
}

.feature-box:hover{
    transform:translateY(-10px);
}

.feature-box h1{
    font-size:52px;
    margin-bottom:15px;
}

.feature-box h3{
    margin-bottom:15px;
    color:#d8b4fe;
}

.feature-box p{
    color:#e2e8f0;
    line-height:1.7;
}

/* FOOTER */

.footer{
    text-align:center;
    padding:25px;

    color:white;

    background:rgba(255,255,255,0.08);

    backdrop-filter:blur(10px);
}

/* RESPONSIVE */

@media(max-width:1000px){

    .main{
        grid-template-columns:1fr;
    }

    .features{
        grid-template-columns:1fr;
    }

    .left h1{
        font-size:45px;
    }
}

</style>

</head>

<body>

<!-- HEADER -->

<div class="header">

    <div class="logo">
        🛒 E-Commerce <span>Analytics</span>
    </div>

    <div class="menu">

        <div>Dashboard</div>
        <div>Reports</div>
        <div>Inventory</div>
        <div>Sales</div>
     <div style="
        color:#c084fc;
        font-weight:600;
    ">

        👤 <%= session.getAttribute("user") %>

    </div>

    <a href="LogoutServlet"

    style="
        text-decoration:none;
        background:linear-gradient(135deg,#dc2626,#ef4444);
        color:white;
        padding:10px 22px;
        border-radius:12px;
        font-weight:600;
    ">

        Logout

    </a>

    </div>

</div>

<!-- MAIN -->

<div class="main">

    <!-- LEFT SIDE -->

    <div class="left">

        <h1>
            Smart <span>Sales & Product</span>
            Analytics Dashboard
        </h1>

        <p>
            Analyze inventory, monitor stock levels,
            discover top discounts, calculate total sales,
            and generate real-time reports using SQL,
            JSP, Java Servlet, JDBC, and MySQL.
        </p>

        <div class="stats">

            <div class="stat-card">
                <h2>500+</h2>
                <p>Products</p>
            </div>

            <div class="stat-card">
                <h2>50%</h2>
                <p>Top Discounts</p>
            </div>

            <div class="stat-card">
                <h2>24/7</h2>
                <p>Analytics</p>
            </div>

        </div>

    </div>

    <!-- DASHBOARD -->

    <div class="dashboard">

        <h2 class="dashboard-title">
            📊 Analytics Dashboard
        </h2>

        <!-- CRUD OPERATIONS -->

        <div class="card">

            <h2 style="
                color:white;
                text-align:center;
                margin-bottom:25px;
                font-size:28px;
            ">
               <!-- ADMIN MANAGEMENT -->

<div class="card">

    <h2 style="
        color:white;
        text-align:center;
        margin-bottom:25px;
        font-size:28px;
    ">
        👨‍💻 Admin Management
    </h2>

    <div style="
        display:grid;
        grid-template-columns:1fr 1fr;
        gap:18px;
    ">

        <!-- ADD ADMIN -->

        <form action="addAdmin.jsp" method="post">

            <button type="submit"
            style="background:linear-gradient(135deg,#7c3aed,#a855f7);">

                ➕ Add Admin

            </button>

        </form>

        <!-- VIEW ADMIN -->

        <form action="ViewAdmin" method="get">

            <button type="submit"
            style="background:linear-gradient(135deg,#2563eb,#3b82f6);">

                📋 View Admin

            </button>

        </form>

    </div>

</div>
                🛠 Product CRUD Operations
            </h2>

            <div style="
                display:grid;
                grid-template-columns:1fr 1fr;
                gap:18px;
            ">

                <form action="addProduct.jsp" method="post">

                    <button type="submit"
                    style="background:linear-gradient(135deg,#16a34a,#22c55e);">
                        ➕ Add Product
                    </button>

                </form>

                <form action="viewProducts.jsp" method="post">

                    <button type="submit"
                    style="background:linear-gradient(135deg,#2563eb,#3b82f6);">
                        📋 View Products
                    </button>

                </form>

                <form action="updateProduct.jsp" method="post">

                    <button type="submit"
                    style="background:linear-gradient(135deg,#d97706,#f59e0b);">
                        ✏️ Update Product
                    </button>

                </form>

                <form action="deleteProduct.jsp" method="post">

                    <button type="submit"
                    style="background:linear-gradient(135deg,#dc2626,#ef4444);">
                        🗑 Delete Product
                    </button>

                </form>

            </div>

        </div>
<!-- SALES MANAGEMENT -->

<div class="card">

    <h2 style="
        color:white;
        text-align:center;
        margin-bottom:25px;
        font-size:28px;
    ">
        🛒 Sales Management
    </h2>

    <div style="
        display:grid;
        grid-template-columns:1fr 1fr;
        gap:18px;
    ">

        <!-- ADD SALE -->

        <form action="addSale.jsp" method="post">

            <button type="submit"
            style="background:linear-gradient(135deg,#0f766e,#14b8a6);">

                ➕ Add Sale

            </button>

        </form>

        <!-- VIEW SALES -->

        <form action="ViewSales" method="get">

            <button type="submit"
            style="background:linear-gradient(135deg,#2563eb,#60a5fa);">

                📋 View Sales

            </button>

        </form>

        <!-- DELETE SALE -->

        <form action="deleteSale.jsp" method="post">

            <button type="submit"
            style="background:linear-gradient(135deg,#dc2626,#ef4444);">

                🗑 Delete Sale

            </button>

        </form>

    </div>

</div>
        <!-- ANALYTICS REPORTS -->

        <div class="card">

            <h2 style="
                color:white;
                text-align:center;
                margin-bottom:25px;
                font-size:28px;
            ">
                📈 Analytics Reports
            </h2>

            <div style="
                display:grid;
                grid-template-columns:1fr 1fr;
                gap:18px;
            ">

                <form action="ReportServlet" method="post">
                    <button name="action" value="outofstock">
                        ❌ Out Of Stock
                    </button>
                </form>

                <form action="ReportServlet" method="post">
                    <button name="action" value="lowstock">
                        ⚠️ Low Stock
                    </button>
                </form>

                <form action="ReportServlet" method="post">
                    <button name="action" value="highprice">
                        💰 High Price
                    </button>
                </form>

                <form action="ReportServlet" method="post">
                    <button name="action" value="lowprice">
                        🪙 Low Price
                    </button>
                </form>

                <form action="ReportServlet" method="post">
                    <button name="action" value="discount">
                        💸 Top Discount
                    </button>
                </form>

                <form action="ReportServlet" method="post">
                    <button name="action" value="bestselling">
                        📈 Best Selling
                    </button>
                </form>

                <form action="ReportServlet" method="post">
                    <button name="action" value="top5">
                        🏆 Top 5 Selling
                    </button>
                </form>

                <form action="ReportServlet" method="post">
                    <button name="action" value="totalsales">
                        📊 Total Revenue
                    </button>
                </form>

                <form action="ReportServlet" method="post">
                    <button name="action" value="categorycount">
                        📦 Category Count
                    </button>
                </form>

                <form action="ReportServlet" method="post">
                    <button name="action" value="averageprice">
                        💵 Average Price
                    </button>
                </form>

            </div>

        </div>

        <!-- SEARCH PRODUCT -->

        <div class="card">

            <h2 style="
                color:white;
                text-align:center;
                margin-bottom:20px;
                font-size:28px;
            ">
                🔍 Search Product
            </h2>

            <form action="ReportServlet" method="post">

                <input type="hidden"
                       name="action"
                       value="checkproduct">

                <input type="text"
                       name="productName"
                       placeholder="Enter Product Name"
                       required>

                <button type="submit">
                    🔎 Search Product
                </button>

            </form>

        </div>

    </div>

</div>

<!-- FEATURES -->

<div class="features">

    <div class="feature-box">

        <h1>📦</h1>

        <h3>Inventory Management</h3>

        <p>
            Track available stock and identify products
            that are low or out of stock instantly.
        </p>

    </div>

    <div class="feature-box">

        <h1>💰</h1>

        <h3>Discount Analytics</h3>

        <p>
            Analyze products with the highest discounts
            and monitor pricing strategies.
        </p>

    </div>

    <div class="feature-box">

        <h1>📈</h1>

        <h3>Sales Reports</h3>

        <p>
            Generate total sales reports dynamically
            using SQL queries and database analysis.
        </p>

    </div>

    <div class="feature-box">

        <h1>⚡</h1>

        <h3>Fast Dashboard</h3>

        <p>
            Beautiful and responsive dashboard with
            real-time database connectivity.
        </p>

    </div>

</div>

<!-- FOOTER -->

<div class="footer">

    <h3>
        E-Commerce Sales & Product Analytics System
    </h3>

    <p>
        Developed using JSP, Java Servlet, JDBC and MySQL
    </p>

</div>

</body>

</html>