<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>

<%
/* ================= SESSION PROTECTION ================= */
String role = (String) session.getAttribute("role");
if(role == null){
    response.sendRedirect("Login_page.jsp");
    return;
}

/* ================= CART SETUP ================= */
ArrayList<Integer> cart = (ArrayList<Integer>) session.getAttribute("cart");
if(cart == null){
    cart = new ArrayList<Integer>();
    session.setAttribute("cart", cart);
}

/* ================= BUTTON ACTIONS ================= */

// Increase quantity
if(request.getParameter("increase") != null){
    int id = Integer.parseInt(request.getParameter("increase"));
    cart.add(id);
}

// Decrease quantity
if(request.getParameter("decrease") != null){
    int id = Integer.parseInt(request.getParameter("decrease"));
    cart.remove(Integer.valueOf(id));
}

// Remove all of one product
if(request.getParameter("remove") != null){
    int id = Integer.parseInt(request.getParameter("remove"));
    while(cart.contains(id)){
        cart.remove(Integer.valueOf(id));
    }
}

// Confirm Cart → next page
if(request.getParameter("placeorderbtn") != null){
    response.sendRedirect("PlaceOrder_page.jsp");
    return;
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Cart</title>
    <style>
        html{
            scrollbar-width: none;
            -ms-overflow-style: none;
        }
        body{
            background: linear-gradient(35deg, #00f2fe, #43e97b);
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            min-height: 100vh;
        }
        .container{
            width: 90%;
            max-width: 1100px;
            margin:auto;
            padding: 30px 0px;
        }
        .topbox{
            background-color: white;
            padding: 18px 22px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0px 10px 25px rgba(0, 0, 0, 0.2);
            border-radius: 16px;
            margin-bottom: 20px;
        }
        .brand img{
            height: 40px;
            width: 160px;
        }
        .btn{
            background-color: #2563eb;
            color: white;
            border: 1px solid #ccc;
            border-radius: 10px;
            padding: 10px 16px;
            font-size: 14px;
            font-weight: bold;
        }
        .btn:hover{
            background-color: white;
            border: 1px solid #2563eb;
            color: #2563eb;
        }
        .headingbox{
            background-color: white;
            border-radius: 16px;
            padding: 18px 22px;
            box-shadow: 0px 10px 25px rgba(0, 0, 0, 0.2);
            margin-bottom: 20px;
        }
        .headingbox h2{
            color: #111;
            margin: 0;
        }
        .headingbox p{
            color: #666;
            font-size: small;
            margin: 6px 0px;
        }
        .tablebox{
            background: white;
            border-radius: 16px;
            box-shadow:0px 10px 25px rgba(0,0,0,0.2);
            padding: 20px;
            margin-bottom: 20px;
        }
        table{
            width: 100%;
            border-collapse: collapse;
        }
        th,td{
            padding: 14px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        th{
            background-color: #2563eb;
            color: white;
        }
        .qtybtn{
            background-color:#ef4444;
            color: white;
            border: none;
            border-radius: 6px;
            padding: 5px 10px;
            font-weight: bold;
            margin:5px;
        }
        .qtybtn:hover{
            background-color: #dc2626;
        }
        .removebtn{
            background:#ef4444;
            color:white;
            border:none;
            padding:6px 12px;
            border-radius:6px;
            font-weight:bold;
            margin: 0;
        }
        .removebtn:hover{
            background:#dc2626;
        }
        .totalamtbox{
            background-color: white;
            padding: 18px 22px;
            border-radius: 16px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .label h3{
            margin: 0;
        }
        .placeorderbtn{
            background-color: #16a34a;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 10px;
            font-weight: bold;
        }
        .placeorderbtn:hover{
            background-color: #15803d;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="topbox">
            <div class="brand">
                <img src="Quick_mart_logo.png" alt="logo">
            </div>
            <div class="navbtns">
                <a href="Product_page.jsp">
                    <button class="btn" name="gobackbtn">Go back to Store</button>
                </a>
            </div>
        </div>

        <div class="headingbox">
            <h2>Your Shopping cart</h2>
            <p>Review items before placing your order.</p>
        </div>

        <div class="tablebox">
            <table>
                <tr>
                    <th>No.</th>
                    <th>Product</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    <th>Subtotal</th>
                    <th></th>
                </tr>

                <%
                if(cart.isEmpty()){
                %>
                <tr>
                    <td colspan="6" style="color: #dc2626;">Your cart is empty.</td>
                </tr>
                <%
                }else{

                    Map<Integer,Integer> quantityMap = new LinkedHashMap<Integer,Integer>();

                    for(int id : cart){
                        if(quantityMap.containsKey(id)){
                            quantityMap.put(id, quantityMap.get(id)+1);
                        }else{
                            quantityMap.put(id,1);
                        }
                    }

                    Connection con = null;
                    PreparedStatement ps = null;
                    ResultSet rs = null;

                    double total = 0;
                    int serial = 1;

                    try{
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        con = DriverManager.getConnection(
                            "jdbc:mysql://localhost:3306/ecommerce",
                            "root",
                            "root"
                        );

                        for(Map.Entry<Integer,Integer> entry : quantityMap.entrySet()){

                            int productId = entry.getKey();
                            int qty = entry.getValue();

                            ps = con.prepareStatement("SELECT * FROM products WHERE product_id=?");
                            ps.setInt(1, productId);
                            rs = ps.executeQuery();

                            if(rs.next()){

                                String name = rs.getString("product_name");
                                double price = rs.getDouble("product_price");
                                double subtotal = price * qty;
                                total += subtotal;
                    %>

                <tr>
                    <td><%= serial++ %>.</td>
                    <td><%= name %></td>
                    <td>&#8377;<%= price %></td>
                    <td>
                        <form method="post" style="display:inline;">
                            <button name="decrease" value="<%= productId %>" class="qtybtn">-</button>
                        </form>
                            <%= qty %>
                        <form method="post" style="display:inline;">
                            <button name="increase" value="<%= productId %>" class="qtybtn">+</button>
                        </form>
                    </td>
                    <td>&#8377;<%= subtotal %></td>
                    <td>
                        <form method="post">
                            <button name="remove" value="<%= productId %>" class="removebtn">Remove</button>
                        </form>
                    </td>
                </tr>

                <%
                            }
                        }
                    }catch(Exception e){
                        out.println("Error: " + e.getMessage());
                    }finally{
                        if(rs!=null) rs.close();
                        if(ps!=null) ps.close();
                        if(con!=null) con.close();
                    }
                %>

            </table>
        </div>

        <div class="totalamtbox">
            <div class="label">
                <h3>Total amount - &#8377;<%= total %></h3>
            </div>
            <div>
                <form method="post">
                    <button name="placeorderbtn" class="placeorderbtn">Confirm Cart</button>
                </form>
            </div>
        </div>

        <%
        }
        %>
    </div>
</body>
</html>