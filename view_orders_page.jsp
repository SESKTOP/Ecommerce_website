<%@page import="java.sql.*"%>
<%
/* ================= SESSION PROTECTION ================= */
String role = (String) session.getAttribute("role");

if(role == null || !role.equals("ADMIN")){
    response.sendRedirect("Login_page.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin - View Orders</title>
    <style>
        body{
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            background: linear-gradient(35deg, #00f2fe, #43e97b);
        }
        .container{
            width: 90%;
            max-width: 1200px;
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
        .backbtn{
            background-color: #2563eb;
            color: white;
            border: none;
            border-radius: 10px;
            padding: 10px 18px;
            font-weight: bold;
        }
        .backbtn:hover{
            background-color: white;
            border: 1px solid #2563eb;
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
        .tablebox{
            background: white;
            border-radius: 16px;
            box-shadow: 0px 10px 25px rgba(0,0,0,0.2);
            padding: 20px;
            overflow-x: auto;
        }
        table{
            width: 100%;
            border-collapse: collapse;
        }
        th, td{
            padding: 14px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        th{
            background-color: #2563eb;
            color: white;
        }
        tr:hover{
            background-color: #f5f5f5;
        }
    </style>
</head>
<body>

<div class="container">

    <div class="topbox">
        <div class="brand">
            <img src="Quick_mart_logo.png" alt="logo">
        </div>
        <a href="Admindashboard_page.jsp">
            <button class="backbtn">Go Back to Dashboard</button>
        </a>
    </div>

    <div class="headingbox">
        <h2>All Orders</h2>
        <p>View all customer orders and purchase details.</p>
    </div>

    <div class="tablebox">
        <table>
            <tr>
                <th>Sr. No.</th>
                <th>Order ID</th>
                <th>User Name</th>
                <th>Order Date</th>
                <th>Delivery Address</th>
                <th>Total Amount</th>
            </tr>

<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

int serial = 1;

try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/ecommerce",
        "root",
        "root"
    );

    String query = "SELECT o.order_id, u.user_name, " +
                   "o.order_date, o.total_amount, o.delivery_address " +
                   "FROM all_order o " +
                   "JOIN users u ON o.user_id = u.user_id " +
                   "ORDER BY o.order_date DESC";

    ps = con.prepareStatement(query);
    rs = ps.executeQuery();

    while(rs.next()){
%>

<tr>
    <td><%= serial++ %></td>
    <td><%= rs.getInt("order_id") %></td>
    <td><%= rs.getString("user_name") %></td>
    <td><%= rs.getTimestamp("order_date") %></td>
    <td><%= rs.getString("delivery_address") %></td>
    <td>&#8377;<%= rs.getDouble("total_amount") %></td>
</tr>

<%
    }

}catch(Exception e){
    out.println("<tr><td colspan='6'>Error: " + e.getMessage() + "</td></tr>");
}
finally{
    if(rs!=null) rs.close();
    if(ps!=null) ps.close();
    if(con!=null) con.close();
}
%>

        </table>
    </div>

</div>

</body>
</html>