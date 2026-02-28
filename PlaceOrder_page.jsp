<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>

<%
/* ================= SESSION PROTECTION ================= */
String role = (String) session.getAttribute("role");
String userEmail = (String) session.getAttribute("userEmail");

if(role == null || userEmail == null){
    response.sendRedirect("Login_page.jsp");
    return;
}

/* ================= GET CART ================= */
ArrayList<Integer> cart = (ArrayList<Integer>) session.getAttribute("cart");

if(cart == null || cart.isEmpty()){
    response.sendRedirect("cart_page.jsp");
    return;
}

/* ================= PREPARE QUANTITY MAP ================= */
Map<Integer,Integer> quantityMap = new LinkedHashMap<Integer,Integer>();

for(int id : cart){
    if(quantityMap.containsKey(id)){
        quantityMap.put(id, quantityMap.get(id)+1);
    } else {
        quantityMap.put(id,1);
    }
}

/* ================= DATABASE CONNECTION ================= */
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

double totalAmount = 0;

/* ================= PLACE ORDER LOGIC ================= */
if(request.getParameter("placeorderbtn") != null){

    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String mobile = request.getParameter("phnumber");
    String address = request.getParameter("address");

    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/ecommerce",
            "root",
            "root"
        );

        /* Get user_id */
        ps = con.prepareStatement("SELECT user_id FROM users WHERE email=?");
        ps.setString(1, userEmail);
        rs = ps.executeQuery();

        int userId = 0;
        if(rs.next()){
            userId = rs.getInt("user_id");
        }

        rs.close();
        ps.close();

        /* Calculate total */
        for(Map.Entry<Integer,Integer> entry : quantityMap.entrySet()){

            ps = con.prepareStatement("SELECT product_price FROM products WHERE product_id=?");
            ps.setInt(1, entry.getKey());
            rs = ps.executeQuery();

            if(rs.next()){
                totalAmount += rs.getDouble("product_price") * entry.getValue();
            }

            rs.close();
            ps.close();
        }

        /* Insert into all_order */
        ps = con.prepareStatement(
            "INSERT INTO all_order (user_id,total_amount,delivery_address,delivery_mobile) VALUES (?,?,?,?)",
            Statement.RETURN_GENERATED_KEYS
        );

        ps.setInt(1, userId);
        ps.setDouble(2, totalAmount);
        ps.setString(3, address);
        ps.setString(4, mobile);

        ps.executeUpdate();

        rs = ps.getGeneratedKeys();
        int orderId = 0;
        if(rs.next()){
            orderId = rs.getInt(1);
        }

        rs.close();
        ps.close();

        /* Insert into current_order */
        for(Map.Entry<Integer,Integer> entry : quantityMap.entrySet()){

            ps = con.prepareStatement(
                "INSERT INTO current_order (order_id,product_id,quantity) VALUES (?,?,?)"
            );

            ps.setInt(1, orderId);
            ps.setInt(2, entry.getKey());
            ps.setInt(3, entry.getValue());
            ps.executeUpdate();
            ps.close();
        }

        /* Clear cart */
        cart.clear();
        session.setAttribute("cart", cart);

        response.sendRedirect("OrderSuccess.jsp");
        return;

    }catch(Exception e){
        out.println("Error: " + e.getMessage());
    }
}

/* ================= CALCULATE TOTAL FOR DISPLAY ================= */
try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/ecommerce",
        "root",
        "root"
    );

    for(Map.Entry<Integer,Integer> entry : quantityMap.entrySet()){

        ps = con.prepareStatement("SELECT * FROM products WHERE product_id=?");
        ps.setInt(1, entry.getKey());
        rs = ps.executeQuery();

        if(rs.next()){
            totalAmount += rs.getDouble("product_price") * entry.getValue();
        }

        rs.close();
        ps.close();
    }

}catch(Exception e){
    out.println("Error loading summary: " + e.getMessage());
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Place Order</title>
    <style>
        html{
            scrollbar-width: none;
            -ms-overflow-style: none;
        }
        body{
            margin: 0;
            padding: 0;
            background: linear-gradient(35deg, #00f2fe, #43e97b);
            font-family: Arial, sans-serif;
            min-height: 100vh;
        }   
        .container{
            width: 90%;
            max-width: 1100px;
            margin: auto;
            padding: 30px 0px;
        }
        .topbox{
            background-color: white;
            border-radius: 16px;
            padding: 18px 22px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0px 10px 25px rgba(0, 0, 0, 0.2);
            margin-bottom: 20px;
        }
        .brand img{
            height: 40px;
            width: 160px;
        }
        .gobackbtn{
            background-color: #2563eb;
            border: 1px solid #ccc;
            border-radius: 10px;
            color: white;
            font-size: 14px;
            font-weight: bold;
            padding: 10px 16px;
        }
        .gobackbtn:hover{
            background-color: white;
            border: 1px solid #2563eb;
            color: #2563eb;
        }
        .tablebox{
            background-color: white;
            padding: 18px 22px;
            border-radius: 16px;
            box-shadow: 0px 10px 25px rgba(0,0,0,0.2);
            margin-bottom: 20px;
        }
        .tablebox h2{
            margin: 0px;
            color: #111;
        }
        table{
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        th,td{
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        th{
            background-color: #2563eb;
            color: white;
        }
        .totalamtbox{
            text-align: right;
            font-weight: bold;
            margin-top: 10px;
        }
        .Detailbox{
            background-color: white;
            border-radius: 16px;
            padding: 18px 22px;
            box-shadow: 0px 10px 25px rgba(0,0,0,0.2);
            margin-bottom: 20px;
        }
        .Detailbox h2{
            margin: 0;
            color: #111;
        }
        .formbox{
            margin-right: 8px;
        }
        .inputbox{
            margin-top: 15px;
            text-align: left; 
        }
        .inputbox label{
            font-weight: bold;
            font-size: small;
            color: #444;
        }
        .inputbox input,
        .inputbox textarea{
            width: 100%;
            margin-top: 6px;
            padding: 10px;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: small;
        }
        .inputbox textarea{
            resize: none;
            height: 80px;
        }
        .inputbox input:focus,
        .inputbox textarea:focus{
            outline: none;
            border-color: #00f2fe;
            box-shadow: 0px 0px 5px rgba(67, 233, 123, 0.7);
        }
        .placeorderbtn{
            background-color: #16a34a;
            color: white;
            border: none;
            padding: 12px 20px;
            border-radius: 10px;
            font-weight: bold;
            font-size: 15px;
            width: 100%;
            margin-top: 15px;
        }
        .placeorderbtn:hover{
            background-color: #15803d;
        }
    </style>
</head>
<body>
    <div class="container">

        <div class="topbox ">
            <div class="brand">
                <img src="Quick_mart_logo.png">
            </div>
            <div>
                <a href="cart_page.jsp">
                    <button name="gobackbtn" class="gobackbtn">Go to Cart</button>
                </a>
            </div>
        </div>

        <div class="tablebox">
            <h2>Order Summery</h2>
            <table>
                <%
                    int serial = 1;
                    for(Map.Entry<Integer,Integer> entry : quantityMap.entrySet()){

                        ps = con.prepareStatement("SELECT * FROM products WHERE product_id=?");
                        ps.setInt(1, entry.getKey());
                        rs = ps.executeQuery();

                        if(rs.next()){
                            double price = rs.getDouble("product_price");
                            int qty = entry.getValue();
                            double subtotal = price * qty;
                %>

                    <tr>
                        <td><%= serial++ %>.</td>
                        <td><%= rs.getString("product_name") %></td>
                        <td>&#8377;<%= price %></td>
                        <td><%= qty %></td>
                        <td>&#8377;<%= subtotal %></td>
                    </tr>

                <%
                }

                    rs.close();
                    ps.close();
                }
                %>
            </table>

            <div class="totalamtbox">
                Total Amount - &#8377;<%= totalAmount %>
            </div>
            
        </div>

        <div class="Detailbox">
            <h2>Delivery Details</h2>
            <div class="formbox">
                <form method="post">
                    <div class="inputbox">
                        <label>Full Name</label>
                        <input type="text" name="name" placeholder="Enter your name.">
                    </div>
                    <div class="inputbox">
                        <label>Email</label>
                        <input type="email" name="email" placeholder="Enter your email Id">
                    </div>
                    <div class="inputbox">
                        <label>Mobile Number</label>
                        <input type="text" name="phnumber" placeholder="Enter your mobile number.">
                    </div>
                    <div class="inputbox">
                        <label>Delivery Address</label>
                        <textarea name="address" placeholder="Enter complete delivery address."></textarea>
                    </div>
                    <button type="submit" name="placeorderbtn" class="placeorderbtn">Place Order</button>
                </form>
            </div>
        </div>
    </div>
</body>
</html>