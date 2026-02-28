<%@page import="java.sql.*"%>
<%@page import="java.sql.*"%>

<%
String errorMessage = "";

if(request.getMethod().equalsIgnoreCase("POST")){

    String email = request.getParameter("email");
    String password = request.getParameter("password");
    String role = request.getParameter("role");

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

        if("USER".equals(role)){

            String query = "SELECT * FROM users WHERE email=? AND user_password=?";
            ps = con.prepareStatement(query);
            ps.setString(1, email);
            ps.setString(2, password);

            rs = ps.executeQuery();

            if(rs.next()){
                session.setAttribute("userEmail", email);
                session.setAttribute("role", "USER");
                response.sendRedirect("Product_page.jsp");
                return;
            } else {
                errorMessage = "Invalid User Credentials";
            }

        }
        else if("ADMIN".equals(role)){

            String query = "SELECT * FROM admins WHERE admin_email=? AND admin_password=?";
            ps = con.prepareStatement(query);
            ps.setString(1, email);
            ps.setString(2, password);

            rs = ps.executeQuery();

            if(rs.next()){
                session.setAttribute("adminEmail", email);
                session.setAttribute("role", "ADMIN");
                response.sendRedirect("Admindashboard_page.jsp");
                return;
            } else {
                errorMessage = "Invalid Admin Credentials";
            }
        }

    }catch(Exception e){
        errorMessage = "Error: " + e.getMessage();
    }
    finally{
        if(rs!=null) try{rs.close();}catch(Exception e){}
        if(ps!=null) try{ps.close();}catch(Exception e){}
        if(con!=null) try{con.close();}catch(Exception e){}
    }
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Login</title>
    <style>
        body{
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            background:linear-gradient(35deg, #00f2fe, #43e97b);
            height:100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .loginbox{
            background: white;
            width: 350px;
            border-radius: 15px;
            padding: 30px;
            text-align: center;
            box-shadow: 0px 10px 25px rgba(0, 0, 0, 0.2);
        }
        .loginbox h2{
            margin-bottom: 10px;
            color: #333;
        }
        .loginbox p{
            margin-top: 0;
            margin-bottom: 25px;
            color: #777;
            font-size:small;
        }
        .inputbox label{
            font-size: small;
            color: #444;
            font-weight: bold;
        }
        .inputbox{
            width: 100%;
            margin-top: 15px;
            text-align: left;
        }
        .inputbox input{
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 8px;
            margin-top: 6px;
            font-size: small;
        }
        .inputbox input:focus {
            outline: none;
            border-color:#00f2fe ;
            box-shadow: 0px 0px 5px rgba(67, 233, 123, 0.7);
        }
        .loginbtn{
            outline: none;
            width: 100%;
            background-color: #0f766e;
            color: white;
            margin-top: 15px;
            border: 1px solid #ccc;
            border-radius: 8px;
            padding: 9px;
        }
        .loginbtn:hover{
            background-color: #159e92;
        }
        .navigate{
            margin-top: 30px;
        }
        .navigate p{
            font-size: 15px;
        }
        .navigate a{
            text-decoration: none;
            color:#0f766e ;
            font-weight: bold;
        }
        .logo img{
            height: 20px;
            width: 80px;
        }
        .dropdown{
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 8px;
            margin-top: 6px;
            font-size: 14px;
            color: #585858;
        }
        .dropdown:focus{
            outline: none;
            border-color:#00f2fe ;
            box-shadow: 0px 0px 5px rgba(67, 233, 123, 0.7);
        }
    </style>
</head>
<body>

    <div class="loginbox">
        <h2>Welcome Back</h2>
        <p>Login to continue shopping</p>
        <% if(!errorMessage.equals("")){ %>
            <div class="error"><%= errorMessage %></div>
        <% } %>
        <form action="Login_page.jsp" method="post">
            <div class="inputbox">
                <label>Email</label>
            <input type="email" name="email" placeholder="Enter your email" required>
            </div>

            <div class="inputbox">
                <label>Password</label>
                <input type="password" name="password" placeholder="Enter your password" required>
            </div>
            <div class="inputbox">
                <label>Role</label>
                <select class="dropdown" name="role" required>
                    <option value="USER">User</option>
                    <option value="ADMIN">Admin</option>
                </select>
            </div>
            <button type="submit" class="loginbtn">Login</button>
            
            <div class="navigate">
                <p>Dont have an account? <a href="Register_page.jsp">Signup</a></p>
            </div>
            <div class="logo">
               <a href="design_page.html"> <img src="Quick_mart_logo.png" alt="logo"> </a>
            </div>
        </form>
    </div>
</body>
</html>