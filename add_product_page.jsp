<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
/* ===== SESSION PROTECTION ===== */
if(session.getAttribute("role") == null || 
   !session.getAttribute("role").equals("ADMIN")){
    response.sendRedirect("Login_page.jsp");
    return;
}

String message = "";

/* ===== HANDLE FORM SUBMISSION ===== */
if(request.getMethod().equalsIgnoreCase("POST") 
   && request.getParameter("addProductbtn") != null){

    String name = request.getParameter("name");
    String desc = request.getParameter("desc");
    String priceStr = request.getParameter("price");
    String category = request.getParameter("category");
    String imgfile = request.getParameter("imgfile");

    try{
        double price = Double.parseDouble(priceStr);

        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/ecommerce",
            "root",
            "root"
        );

        String query = "INSERT INTO products (product_name, product_desc, product_price, product_category, product_image) VALUES (?, ?, ?, ?, ?)";
        PreparedStatement ps = con.prepareStatement(query);

        ps.setString(1, name);
        ps.setString(2, desc);
        ps.setDouble(3, price);
        ps.setString(4, category);
        ps.setString(5, imgfile);

        int rows = ps.executeUpdate();

        if(rows > 0){
            message = "Product added successfully!";
        } else {
            message = "Failed to add product.";
        }

        ps.close();
        con.close();

    }catch(Exception e){
        message = "Error: " + e.getMessage();
    }
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Add_Product</title>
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
        .brand img{
            height: 40px;
            width: 160px;
        }
        .gobackbtn{
            background-color: #2563eb;
            color: white;
            font-weight: bold;
            font-size: 14px;
            padding: 10px 18px;
            border: none;
            border-radius: 10px;
        }
        .gobackbtn:hover{
            color: #2563eb;
            background-color: white;
            border: 1px solid #2563eb;
        }
        .headingbox{
            background-color: white;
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
        .formbox{
            width: 550px;
            background-color: white;
            border-radius: 16px;
            box-shadow: 0px 10px 25px rgba(0, 0, 0, 0.2);
            padding: 30px;
            text-align: center;
            margin: 20px auto;
        }
        .formbox h3{
            margin-top: 0px;
            margin-bottom: 15px;
            color: #333;
        }
        .inputbox{
            width: 100%;
            margin-top: 15px;
            text-align: left;
        }
        .inputbox label{
            font-size: small;
            color: #444;
            font-weight: bold;
        }
        .inputbox input{
        width: 100%;
        margin-top: 6px;
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 8px;
        font-size: small;
        }
        .inputbox input:focus{
        outline: none;
        border-color: #00f2fe;
        box-shadow: 0px 0px 5px rgba(67, 233, 123, 0.7);
        }
        .formbox button{
            margin-top: 10px;
            outline: none;
            width: 100%;
            color: white;
            border: 1px solid #ccc;
            border-radius: 8px;
            background-color: #2563eb;
            padding: 9px;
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
            <div>
                <a href="Admindashboard_page.jsp"><button class="gobackbtn">Go back to Dashboard</button></a>
            </div>
        </div>
        
        <div class="headingbox">
            <h2>Add Product</h2>
            <p>Add a new product in the store and database.</p>
        </div>

        <div class="formbox">
            <h3>Add Product Details</h3>
            <% if(!message.equals("")){ %>
                <div class="message"><%= message %></div>
            <% } %>
            <form method="post">
                <div class="inputbox">
                    <label>Product Name</label>
                    <input type="text" name="name" placeholder="eg: Milk" required>
                </div>
                <div class="inputbox">
                    <label>Product Description</label>
                    <input type="text" name="desc" placeholder="eg: Pure and fresh toned milk." required>
                </div>
                <div class="inputbox">
                    <label>Price</label>
                    <input type="text" name="price" placeholder="eg: &#8377;XX" required>
                </div>
                <div class="inputbox">
                    <label>Category</label>
                    <input type="text" name="category" placeholder="eg: Dairy/Electronics/Grooming etc." required>
                </div>
                <div class="inputbox">
                    <label>Product Image</label>
                    <input type="text" name="imgfile" placeholder="Format: img_name.png" required>
                </div>
                    <button type="submit" name="addProductbtn">Add Product</button>
            </form>
        </div>
    </div>
</body>
</html>