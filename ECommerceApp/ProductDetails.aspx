<%@ Page Title="Product Details" Language="C#" AutoEventWireup="true" CodeBehind="ProductDetails.aspx.cs" Inherits="ECommerceApp.ProductDetails" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Product Details - Mini Daraz</title>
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

            <asp:Label ID="lblMessage" runat="server" CssClass="alert-success" Visible="false"></asp:Label>

            <div class="detail-row">
                <asp:Image ID="imgProduct" runat="server" />
                <div class="detail-info">
                    <h2><asp:Label ID="lblName" runat="server"></asp:Label></h2>
                    <span class="category-badge"><asp:Label ID="lblCategory" runat="server"></asp:Label></span>
                    <p class="price-big">Rs. <asp:Label ID="lblPrice" runat="server"></asp:Label></p>
                    <p>This is a premium quality product. Designed for comfort, durability and everyday use.</p>
                    <div class="detail-buttons">
                        <asp:Button ID="btnAddToCart" runat="server" Text="Add to Cart" CssClass="btn btn-orange" OnClick="btnAddToCart_Click" />
                        <a href="Products.aspx" class="btn btn-outline">Back to Products</a>
                    </div>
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
