<%
/* ================= SESSION CHECK ================= */
String role = (String) session.getAttribute("role");

if(role == null){
    response.sendRedirect("Login_page.jsp");
    return;
}

/* ================= LOGOUT ================= */
if(request.getParameter("logoutbtn") != null){
    session.invalidate();
    response.sendRedirect("design_page.html");
    return;
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order_Success</title>
    <style>
        body{
            margin: 0;
            padding: 0;
            min-height: 100vh;
            background: linear-gradient(35deg, #00f2fe, #43e97b);
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: Arial, sans-serif;
        }
        .displaybox{
            background-color: white;
            border-radius: 15px;
            width: 500px;
            padding: 30px;
            text-align: center;
            box-shadow: 0px 10px 25px rgba(0, 0, 0, 0.2);
        }
        .brand img{
            height: 40px;
            width:160px ;
        }
        .displaybox h2{
            margin-top: 5px;
            color: #333;
        }
        .logoutbtn{
            background-color: #ef4444;
            border: none;
            border-radius: 8px;
            padding: 10px 12px;
            font-size: 14px;
            margin-top: 10px;
            color: white;
            width: 100px;
        }
        .logoutbtn:hover{
            background-color: #dc2626;
        }
    </style>
</head>
<body>
    
    <div class="displaybox">
        <div class="brand">
            <img src="Quick_mart_logo.png" alt="logo">
        </div>
        <h2>Sucessfully Placed Your Order!!</h2>
        
        <div class="btn">
            <form method="post">
                <button class="logoutbtn" name="logoutbtn">Logout</button>
            </form>
        </div>
    </div>

</body>
</html>