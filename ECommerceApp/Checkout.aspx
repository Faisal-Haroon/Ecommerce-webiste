<%@ Page Title="Checkout" Language="C#" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="ECommerceApp.Checkout" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Checkout - Mini Daraz</title>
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

            <h2>Checkout</h2>

            <asp:Panel ID="pnlForm" runat="server">
                <div class="form-group">
                    <label>Full Name</label>
                    <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ControlToValidate="txtName" runat="server"
                        ErrorMessage="Name is required" CssClass="error-msg" />
                </div>
                <div class="form-group">
                    <label>Address</label>
                    <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="3"></asp:TextBox>
                    <asp:RequiredFieldValidator ControlToValidate="txtAddress" runat="server"
                        ErrorMessage="Address is required" CssClass="error-msg" />
                </div>
                <div class="form-group">
                    <label>Phone</label>
                    <asp:TextBox ID="txtPhone" runat="server"></asp:TextBox>
                    <asp:RequiredFieldValidator ControlToValidate="txtPhone" runat="server"
                        ErrorMessage="Phone is required" CssClass="error-msg" />
                </div>
                <h4>Order Total: <asp:Label ID="lblTotal" runat="server"></asp:Label></h4>
                <asp:Button ID="btnPlaceOrder" runat="server" Text="Place Order" CssClass="btn btn-orange" OnClick="btnPlaceOrder_Click" />
            </asp:Panel>

            <asp:Label ID="lblConfirmation" runat="server" CssClass="alert-success" Visible="false"></asp:Label>

        </div>
    </form>

    <div class="footer">
        <p>&copy; 2026 Mini Daraz. All rights reserved.</p>
        <p>Simple &amp; Secure E-Commerce Web App</p>
    </div>

</body>
</html>
