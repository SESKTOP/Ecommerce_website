<%@page import="java.sql.*"%>
<%
/* ================= SESSION PROTECTION ================= */
String role = (String) session.getAttribute("role");

if(role == null || !role.equals("ADMIN")){
    response.sendRedirect("Login_page.jsp");
    return;
}

String message = "";

/* ================= DELETE ADMIN ================= */
if(request.getParameter("deleteAdmin") != null){

    int adminId = Integer.parseInt(request.getParameter("deleteAdmin"));

    Connection con = null;
    PreparedStatement ps = null;

    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/ecommerce",
            "root",
            "root"
        );

        String query = "DELETE FROM admins WHERE admin_id=?";
        ps = con.prepareStatement(query);
        ps.setInt(1, adminId);

        int i = ps.executeUpdate();

        if(i > 0){
            message = "Admin deleted successfully!";
        }else{
            message = "Failed to delete admin.";
        }

    }catch(Exception e){
        message = "Error: " + e.getMessage();
    }
    finally{
        if(ps != null) ps.close();
        if(con != null) con.close();
    }
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Delete Product</title>
    <style>
        body{
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            background:linear-gradient(35deg,#00f2fe,#43e97b);
        }
        .container{
            width: 90%;
            max-width: 1100px;
            margin: auto;
            padding: 30px 0px;
        }
        .topbox{
            background:white;
            padding:18px 22px;
            border-radius:16px;
            box-shadow:0px 10px 25px rgba(0,0,0,0.2);
            display:flex;
            justify-content:space-between;
            align-items:center;
            margin-bottom:20px;
        }
        .brand img{
            height:40px;
            width:160px;
        }
        .backbtn{
            background:#2563eb;
            color:white;
            padding:10px 18px;
            border:none;
            border-radius:10px;
            font-weight:bold;
        }
       .backbtn:hover{
            background-color: white;
            border: 1px solid #2563eb;
            color: #2563eb;
        }
        .headingbox{
            background:white;
            padding:18px 22px;
            border-radius:16px;
            box-shadow:0px 10px 25px rgba(0,0,0,0.2);
            margin-bottom:20px;
        }
        .headingbox h2{
            margin:0;
        }
        .headingbox p{
            margin:6px 0px;
            color:#666;
            font-size:14px;
        }
        .tablebox{
            background: white;
            border-radius: 16px;
            box-shadow: 0px 10px 25px rgba(0,0,0,0.2);
            padding:20px;
        }
        table{
            width: 100%;
            border-collapse: collapse;
        }
        th,td{
            padding: 12px;
            border-bottom: 1px solid #ddd;
            text-align: center;
        }
        th{
            background: #2563eb;
            color: white;
        }
        .deletebtn{
            background: #ef4444;
            color: white;
            border: none;
            padding: 6px 12px;
            border-radius: 6px;
            font-weight: bold;
            cursor:pointer;
        }
        .deletebtn:hover{
            background: #dc2626;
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
        <h2>Manage Admins</h2>
        <p>Remove admin acess for an account.</p>
    </div>

    <div class="tablebox">
        <% if(!message.equals("")){ %>
            <div class="message"><%= message %></div>
        <% } %>
        <form method="post">
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Password</th>
                <th>Delete</th>
            </tr>
                <%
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

                    String query = "SELECT * FROM admins";
                    ps = con.prepareStatement(query);
                    rs = ps.executeQuery();

                    while(rs.next()){
                %>

                <tr>
                    <td><%= rs.getInt("admin_id") %></td>
                    <td><%= rs.getString("admin_name") %></td>
                    <td><%= rs.getString("admin_email") %></td>
                    <td><%= rs.getString("admin_password") %></td>
                    <td><button class="deletebtn" name="deleteAdmin" value="<%= rs.getInt("admin_id") %>">Remove</button></td>
                </tr>

                <%
                    }

                }catch(Exception e){
                    out.println("Error: " + e.getMessage());
                }
                finally{
                    if(rs != null) rs.close();
                    if(ps != null) ps.close();
                    if(con != null) con.close();
                }
                %>

        </table>
        </form>
    </div>

</div>
</body>
</html>