<%@ Page Title="About Us" Language="C#" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="ECommerceApp.About" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>About Us - Mini Daraz</title>
    <link href="Content/MyStyle.css" rel="stylesheet" />
</head>
<body>

    <div class="navbar">
        <div class="navbar-inner">
            <a class="brand" href="Products.aspx">Mini Daraz</a>
            <a href="Products.aspx">Products</a>
            <a href="Cart.aspx">Cart</a>
            <a href="About.aspx">About</a>
            <a href="Contact.aspx">Contact</a>
        </div>
    </div>

    <form id="form1" runat="server">
        <div class="container">

            <div class="jumbotron">
                <h1>About Our Shop</h1>
                <p>We provide high-quality clothes, electronics, and accessories at the best prices.</p>
                <hr />
                <p>Founded in 2026, Mini Daraz has grown from a student lab project to a fully functional demo e-commerce web application. Our mission is to deliver excellent products with simple, secure, and fast shopping experience.</p>
                <a class="btn btn-orange" href="Products.aspx">Shop Now</a>
            </div>

            <div class="features">
                <div class="feature-card">
                    <h4 class="text-orange">Fast Delivery</h4>
                    <p>Quick shipping to your doorstep for all orders.</p>
                </div>
                <div class="feature-card">
                    <h4 class="text-orange">Best Quality</h4>
                    <p>Handpicked premium products tested for durability.</p>
                </div>
                <div class="feature-card">
                    <h4 class="text-orange">24/7 Support</h4>
                    <p>Friendly customer service ready to help you anytime.</p>
                </div>
            </div>

        </div>
    </form>

    <div class="footer">
        <p>&copy; 2026 Mini Daraz. All rights reserved.</p>
        <p>Simple &amp; Secure E-Commerce Web App</p>
    </div>

</body>
</html>
