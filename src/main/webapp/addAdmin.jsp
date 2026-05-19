 <%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>
<head>

<meta charset="UTF-8">

<title>Add Admin</title>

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

    background:
    linear-gradient(rgba(15,23,42,0.85),
    rgba(15,23,42,0.92)),

    url('https://images.unsplash.com/photo-1556740749-887f6717d7e4?q=80&w=1400');

    background-size:cover;
    background-position:center;

    min-height:100vh;

    display:flex;
    justify-content:center;
    align-items:center;
}

/* MAIN BOX */

.container{

    width:450px;

    background:rgba(255,255,255,0.12);

    backdrop-filter:blur(15px);

    border:1px solid rgba(255,255,255,0.15);

    border-radius:30px;

    padding:45px;

    box-shadow:0 10px 40px rgba(0,0,0,0.5);

    color:white;
}

/* TITLE */

.title{

    text-align:center;

    font-size:38px;

    margin-bottom:35px;

    font-weight:700;
}

/* LABELS */

label{

    display:block;

    margin-bottom:10px;

    font-size:17px;

    font-weight:500;
}

/* INPUTS */

input{

    width:100%;

    padding:15px;

    margin-bottom:25px;

    border:none;

    border-radius:14px;

    font-size:16px;

    background:rgba(255,255,255,0.9);

    outline:none;
}

/* BUTTON */

button{

    width:100%;

    padding:16px;

    border:none;

    border-radius:15px;

    background:linear-gradient(135deg,#7e22ce,#9333ea);

    color:white;

    font-size:20px;

    font-weight:600;

    cursor:pointer;

    transition:0.3s;
}

button:hover{

    transform:scale(1.03);

    box-shadow:0 8px 20px rgba(147,51,234,0.5);
}

/* ICON */

.icon{

    text-align:center;

    font-size:65px;

    margin-bottom:10px;
}

/* SUBTITLE */

.subtitle{

    text-align:center;

    color:#e2e8f0;

    margin-bottom:30px;

    line-height:1.6;
}

</style>

</head>

<body>

<div class="container">

    <div class="icon">
        👨‍💼
    </div>

    <h1 class="title">
        Add Admin
    </h1>

    <p class="subtitle">
        Manage administrator details securely
    </p>

    <form action="AddAdminServlet" method="post">

        <label>
            Admin Name
        </label>

        <input type="text"
        name="admin_name"
        placeholder="Enter Admin Name"
        required>

        <label>
            Username
        </label>

        <input type="text"
        name="username"
        placeholder="Enter Username"
        required>

        <label>
            Password
        </label>

        <input type="password"
        name="password"
        placeholder="Enter Password"
        required>

        <button type="submit">

            ➕ Add Admin

        </button>

    </form>

</div>

</body>
</html>