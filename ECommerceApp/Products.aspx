<%@ Page Title="Products" Language="C#" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="ECommerceApp.Products" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Products - Mini Daraz</title>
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

            <h2>Our Products</h2>

            <div class="search-bar">
                <asp:TextBox ID="txtSearch" runat="server" placeholder="Search products..."></asp:TextBox>
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-orange" OnClick="btnSearch_Click" />
                <asp:DropDownList ID="ddlCategory" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlCategory_SelectedIndexChanged">
                    <asp:ListItem Text="All Categories" Value="" />
                    <asp:ListItem Text="Clothes" Value="Clothes" />
                    <asp:ListItem Text="Electronics" Value="Electronics" />
                    <asp:ListItem Text="Accessories" Value="Accessories" />
                </asp:DropDownList>
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="alert-success" Visible="false"></asp:Label>

            <div class="product-grid">
                <asp:Repeater ID="rptProducts" runat="server" OnItemCommand="rptProducts_ItemCommand">
                    <ItemTemplate>
                        <div class="card">
                            <a href='ProductDetails.aspx?id=<%# Eval("ProductId") %>'>
                                <img src='<%# Eval("ImageUrl") %>' alt="product" />
                            </a>
                            <div class="card-body">
                                <h5>
                                    <a href='ProductDetails.aspx?id=<%# Eval("ProductId") %>'><%# Eval("Name") %></a>
                                </h5>
                                <p class="price">Rs. <%# Eval("Price") %></p>
                                <asp:LinkButton ID="btnAddToCart" runat="server" CssClass="btn btn-orange"
                                    CommandName="AddToCart" CommandArgument='<%# Eval("ProductId") %>'>
                                    Add to Cart
                                </asp:LinkButton>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

        </div>
    </form>

    <div class="footer">
        <p>&copy; 2026 Mini Daraz. All rights reserved.</p>
        <p>Simple &amp; Secure E-Commerce Web App</p>
    </div>

</body>
</html>
