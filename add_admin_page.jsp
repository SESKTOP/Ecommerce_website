<%@page import="java.sql.*"%>
<%
/* ================= SESSION PROTECTION ================= */
String role = (String) session.getAttribute("role");

if(role == null || !role.equals("ADMIN")){
    response.sendRedirect("Login_page.jsp");
    return;
}

/* ================= ADD ADMIN LOGIC ================= */
String message = "";

if(request.getParameter("addnewadmin") != null){

    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    Connection con = null;
    PreparedStatement ps = null;

    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/ecommerce",
            "root",
            "root"
        );

        String query = "INSERT INTO admins (admin_name, admin_email, admin_password) VALUES (?, ?, ?)";
        ps = con.prepareStatement(query);
        ps.setString(1, name);
        ps.setString(2, email);
        ps.setString(3, password);

        int i = ps.executeUpdate();

        if(i > 0){
            message = "New Admin Added Successfully!";
        }else{
            message = "Failed to add admin.";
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
    <title>Admin Add_Admin</title>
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
            margin: auto;
            max-width: 1100px;
            padding: 30px 0px;
        }
        .topbox{
            background-color: white;
            padding: 18px 22px;
            border-radius: 16px;
            box-shadow: 0px 10px 25px rgba(0, 0, 0, 0.2);
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        .topbox img{
            height: 40px;
            width: 160px;
        }
        .gobackbtn{
            background-color: #2563eb;
            color: white;
            font-weight: bold;
            font-size: 14px;
            border: none;
            border-radius: 10px;
            padding: 10px 18px;
        }
        .gobackbtn:hover{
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
            margin: 0;
            color: #111;
        }
        .headingbox p{
            margin: 6px 0px;
            color: #666;
            font-size: 14px;
        }
        .formbox{
            background-color: white;
            border-radius: 16px;
            width: 550px;
            padding: 30px;
            text-align: center;
            margin: 20px auto;
            box-shadow: 0px 10px 25px rgba(0, 0, 0, 0.2);
        }
        .formbox h3{
            color: #333;
            margin-bottom: 15px;
            margin-top: 0px;
        }
        .inputbox{
            width: 100%;
            margin-bottom: 15px;
            text-align: left;
        }
        .inputbox label{
            color: #444;
            font-size: small;
            font-weight: bold;
        }
        .inputbox input{
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: small;
            margin-top: 6px;
        }
        .inputbox input:focus{
            outline: none;
            border-color: #00f2fe;
            box-shadow: 0px 0px 5px rgba(67, 233, 123, 0.7);
        }
        .formbox button{
            width: 100%;
            outline: none;
            margin-top: 10px;
            background-color: #2563eb;
            border: 1px solid #ccc;
            border-radius: 8px;
            padding: 9px;
            color: white;
            font-weight: bold;
        }
        .formbox button:hover{
            background-color: #3d75ed;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="topbox">
            <div class="brand">
                <img src="Quick_mart_logo.png" alt="logo">
            </div>
            <div class="back_button">
                <a href="Admindashboard_page.jsp"><button name="gobackbtn" class="gobackbtn">Go back to Dashboard</button></a>
            </div>
        </div>

        <div class="headingbox">
            <h2>Add Admin</h2>
            <p>Give admin acess to another person.</p>
        </div>

        <div class="formbox">
            <h3>Add Admin Details</h3>
            <% if(!message.equals("")){ %>
                <div class="message"><%= message %></div>
            <% } %>
            <form>
                <div class="inputbox">
                    <label>Full Name</label>
                    <input type="text" name="name" placeholder="Enter full name." required>
                </div>
                <div class="inputbox">
                    <label>Email</label>
                    <input type="text" name="email" placeholder="Enter email Id." required>
                </div>
                <div class="inputbox">
                    <label>Password</label>
                    <input type="text" name="password" placeholder="Enter password." required>
                </div>

                <button type="submit" name="addnewadmin">Add admin</button>
            </form>
        </div>
    </div>
</body>
</html>