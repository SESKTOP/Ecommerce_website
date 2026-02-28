<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
/* ===== LOGOUT ===== */
if(request.getParameter("logout") != null){
    session.invalidate();
    response.sendRedirect("Login_page.jsp");
    return;
}
/* ===== SESSION PROTECTION ===== */
if(session.getAttribute("role") == null || 
   !session.getAttribute("role").equals("ADMIN")){
    response.sendRedirect("Login_page.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    <style>
        html{
            scrollbar-width: none;
            -ms-overflow-style: none;
        }
        body{
            margin: 0;
            padding: 0;
            min-height: 100vh;
            font-family: Arial, sans-serif;
            background: linear-gradient(35deg, #00f2fe, #43e97b);
        }
        .container{
            width: 90%;
            max-width: 1100px;
            margin: auto;
            padding: 30px 0px;
        }
        .topbox{
            background: white;
            padding: 18px 22px;
            border-radius: 16px;
            box-shadow: 0px 10px 25px rgba(0, 0, 0, 0.2);
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        .brand img{
            height: 40px;
            width: 160px;
        }
        .btns{
            display: flex;
            gap: 10px;
        }
        .logoutbtn{
            background: #ef4444;
            color: white;
            font-size: 14px;
            font-weight: bold;
            padding: 10px 18px;
            border: none;
            border-radius: 10px;
        }
        .logoutbtn:hover{
            background-color: #dc2626;
        }
        .productpagebtn{
            background-color: #2563eb;
            color: white;
            font-weight: bold;
            font-size: 14px;
            padding: 10px 18px;
            border: none;
            border-radius: 10px;
        }
        .productpagebtn:hover{
            color: #2563eb;
            background-color: white;
            border: 1px solid #2563eb;
        }
        .headingbox{
            background: white;
            padding: 18px 22px;
            border-radius: 16px;
            box-shadow: 0px 10px 25px rgba(0, 0, 0, 0.2);
            margin-bottom: 20px;
        }
        .headingbox h2{
            margin: 0;
            color: #111;
        }
        .headingbox p{
            color: #666;
            font-size: 14px;
            margin: 6px 0px;
        }
        .dashboardgrid{
            display: grid;
            grid-template-columns: repeat(2,1fr);
            gap: 20px;
        }
        .card{
            background: white;
            padding: 30px;
            border-radius: 16px;
            box-shadow: 0px 10px 25px rgba(0, 0, 0, 0.2);
            text-align: center;
            transition: 0.2s;
        }
        .card:hover{
            transform: translateY(-5px);
        }
        .card h3{
            margin-bottom: 10px;
        }
        .card p{
            color: #555;
            font-size: 14px;
        }
        .card a{
            text-decoration: none;
            display: inline-block;
            background-color: #2563eb;
            color: white;
            margin-top: 15px;
            border-radius: 10px;
            font-weight: bold;
            padding: 10px 18px;
        }
        .card a:hover{
            background-color: #1d4ed8;
        }
    </style>
</head>
<body>
    <div class="container">
        
        <div class="topbox">
            <div class="brand">
                <img src="Quick_mart_logo.png" alt="logo">
            </div>
            <div class="btns">
                <a href="Product_page.jsp"><button name="productpagebtn" class="productpagebtn">Go to store</button></a>
            <form method="post">
                <button class="logoutbtn" name="logout">Logout</button>
            </form>
            </div>
        </div>

        <div class="headingbox">
            <h2>Admin Dashboard</h2>
            <p>Manage products, orders and administrators</p>
        </div>

        <div class="dashboardgrid">
            <div class="card">
                <h3>Add Product</h3>
                <p>Add new products to the store database.</p>
                <a href="add_product_page.jsp">Open</a>
            </div>
            <div class="card">
                <h3>Delete Product</h3>
                <p>Remove products from the store.</p>
                <a href="delete_product_page.jsp">Open</a>
            </div>
            <div class="card">
                 <h3>Add New Admin</h3>
                <p>Create another administrator account.</p>
                <a href="add_admin_page.jsp">Open</a>
            </div>
            <div class="card">
                 <h3>Remove Admin</h3>
                <p>Remove the existing account admin acess.</p>
                <a href="delete_admin_page.jsp">Open</a>
            </div>
            <div class="card">
                 <h3>View Orders</h3>
                <p>See all customer orders and details.</p>
                <a href="view_orders_page.jsp">Open</a>
            </div>
        </div>

    </div>
</body>
</html>