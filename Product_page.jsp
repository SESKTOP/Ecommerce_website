<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>
<%
/* ================= SESSION PROTECTION ================= */
String role = (String) session.getAttribute("role");

if(role == null || (!role.equals("USER") && !role.equals("ADMIN"))){
    response.sendRedirect("Login_page.jsp");
    return;
}

/* ================= CART SETUP ================= */
ArrayList<Integer> cart = (ArrayList<Integer>) session.getAttribute("cart");

if(cart == null){
    cart = new ArrayList<Integer>();
    session.setAttribute("cart", cart);
}

/* ================= ADD TO CART ================= */
if(request.getParameter("product") != null){
    int productId = Integer.parseInt(request.getParameter("product"));
    cart.add(productId);
}

/* ================= BUTTON ACTIONS ================= */
if(request.getParameter("viewcart") != null){
    response.sendRedirect("cart_page.jsp");
    return;
}

if(request.getParameter("logout") != null){
    session.invalidate();
    response.sendRedirect("Login_page.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quick Mart Products</title>
    <style>
        html{
            scrollbar-width: none;
            -ms-overflow-style: none;       
        }
        body{
        margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
        background:linear-gradient(35deg, #00f2fe, #43e97b);
        min-height: 100vh;    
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
        .navbtns{
            display: flex;
            gap: 12px;
        }
        .btn{
            background-color: #2563eb;
            color: white;
            font-weight: bold;
            font-size: 14px;
            padding: 10px 16px;
            border: 1px solid #ccc;
            border-radius: 10px;
        }
        .btn:hover{
            background-color: white;
            color: #2563eb;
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
        .product_grid{
            display: grid;
            grid-template-columns: repeat(4,1fr);
            gap: 18px;
        }
        .card{
            background-color: white;
            padding: 18px;
            border-radius: 16px;
            box-shadow:  0px 10px 25px rgba(0, 0, 0, 0.2);
        }
        .tag{
            display: inline-block;
            border-radius: 20px;
            font-size: 10px;
            font-weight: bold;
            background-color: #e9f2ff;
            color: #2563eb;
            padding: 5px 10px;
            margin-bottom: 10px;
        }
        .item_img{
            display: flex;
            justify-content: center;
            align-items: center;
            margin-bottom: 10px;
        }
        .item_img img{
            height: 80px;
            width: 80px;
        }
        .pname{
            font-size: 16px;
            font-weight: bold;
            margin: 0;
            color: #111;
        }
        .pdesc{
            font-size: 14px;
            color: #666;
            margin-top: 8px;
        }
        .price{
            font-weight: bold;
            font-size: 16px;
            margin-top: 5px;
            color: #0f172a;
            margin-bottom: 10px;
        }
        .buttondiv{
            display: flex;
            justify-content: center;
        }
        .addbtn{
            width: 80%;
            padding: 5px;
            border: none;
            border-radius: 10px;
            background-color: #2563eb;
            color: white;
            font-weight: bold;
            font-size: 12px ;
        }
        .addbtn:hover{
            background-color: #1d4ed8;
        }
    </style>
</head>
<body>

<form method="post">

<div class="container">

    <div class="topbox">
        <div class="brand">
            <img src="Quick_mart_logo.png" alt="logo">
        </div>
        <div class="navbtns">
            <button class="btn" name="viewcart">View Cart (<%= cart.size() %>)</button>
            <button class="btn" name="logout">Logout</button>
        </div>
    </div>

    <div class="headingbox">
        <h2>E-commerce Products</h2>
        <p>Select items and add them to your cart.</p>
    </div>

    <div class="product_grid">

<%
/* ================= LOAD PRODUCTS FROM DB ================= */
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/ecommerce",
        "root",
        "root"
    );

    ps = con.prepareStatement("SELECT * FROM products");
    rs = ps.executeQuery();

    while(rs.next()){
%>

        <div class="card">
            <div class="tag"><%= rs.getString("product_category") %></div>
            <div class="item_img">
                <img src="<%= rs.getString("product_image") %>">
            </div>
            <p class="pname"><%= rs.getString("product_name") %></p>
            <p class="pdesc"><%= rs.getString("product_desc") %></p>
            <p class="price">&#8377;<%= rs.getDouble("product_price") %></p>
            <div class="buttondiv">
                <button class="addbtn"
                        name="product"
                        value="<%= rs.getInt("product_id") %>">
                    Add to Cart
                </button>
            </div>
        </div>

<%
    }

}catch(Exception e){
    out.println("Error loading products: " + e.getMessage());
}
finally{
    if(rs!=null) rs.close();
    if(ps!=null) ps.close();
    if(con!=null) con.close();
}
%>

    </div>
</div>

</form>
</body>
</html>