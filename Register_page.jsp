<%@page import="java.sql.*"%>
<%
String message = "";

if(request.getMethod().equalsIgnoreCase("POST")){

    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String mobile = request.getParameter("mobile");
    String password = request.getParameter("password");

    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/ecommerce",
            "root",
            "root"
        );

        String query = "INSERT INTO users(user_name,email,user_mobile,user_password) VALUES(?,?,?,?)";
        PreparedStatement ps = con.prepareStatement(query);

        ps.setString(1, name);
        ps.setString(2, email);
        ps.setString(3, mobile);
        ps.setString(4, password);

        int i = ps.executeUpdate();

        if(i > 0){
            response.sendRedirect("Login_page.jsp");
        }

        ps.close();
        con.close();

    }catch(Exception e){
        message = "Registration Failed: " + e.getMessage();
    }
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Signup</title>
    <style>
    body{
        margin: 0;
        padding: 0;
        background: linear-gradient(35deg, #00f2fe, #43e97b);
        font-family: Arial, sans-serif;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }
    .registerbox{
        background: white;
        width: 350px;
        border-radius: 15px;
        padding: 30px;
        text-align: center;
        box-shadow: 0px, 10px, 25px rgba(0, 0, 0, 0.2);
    }
    .registerbox h2{
        margin-top: 0;
        margin-bottom: 10px;
        color: #333;
    }
    .registerbox p{
        margin-top: 0;
        margin-bottom: 15px;
        color: #777;
        font-size: small;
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
        margin-top: 6px;
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 8px;
        font-size: small;
    }
    .inputbox input:hover{
        outline: none;
        border-color: #00f2fe;
        box-shadow: 0px 0px 5px rgba(67, 233, 123, 0.7);
    }
    .registerbtn{
        margin-top: 15px;
        outline: none;
        width: 100%;
        color: white;
        border: 1px solid #ccc;
        border-radius: 8px;
        background-color: #0f766e;
        padding: 9px;
    }
    .registerbtn:hover{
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
        font-weight: bold;
        color: #0f766e;
    }
    .logo img{
            height: 20px;
            width: 80px;
        }
    </style>
</head>
<body>
    <div class="registerbox">
        <h2>Create Account</h2>
        <p>Register to start shopping</p>
        <% if(!message.equals("")){ %>
            <div class="error"><%= message %></div>
        <% } %>
        <form action="Register_page.jsp" method="post">
            <div class="inputbox">
                <label>Full Name</label>
                <input type="text" name="name" placeholder="Enter your full name" required>
            </div>
            <div class="inputbox">
                <label>Email</label>
                <input type="email" name="email" placeholder="Enter your email" required>
            </div>
            <div class="inputbox">
                <label>Mobile Number</label>
                <input type="tel" name="mobile" placeholder="Enter your mobile number" required>
            </div>
            <div class="inputbox">
                <label>Password</label>
                <input type="password" name="password" placeholder="Create a password" required>
            </div>
                <button type="submit" class="registerbtn">Register</button>

            <div class="navigate">
                <p>Already have an account? <a href="Login_page.jsp">Login</a></p>
            </div>
            <div class="logo">
               <a href="design_page.html"> <img src="Quick_mart_logo.png" alt="logo"> </a>
            </div>
        </form>
    </div>
</body>
</html>