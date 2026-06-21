<%@ Page Title="Cart" Language="C#" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="ECommerceApp.Cart" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Cart - Mini Daraz</title>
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

            <h2>Your Cart</h2>

            <asp:GridView ID="gvCart" runat="server" AutoGenerateColumns="false" CssClass="cart-table"
                OnRowCommand="gvCart_RowCommand" DataKeyNames="ProductId">
                <Columns>
                    <asp:BoundField DataField="ProductName" HeaderText="Product" />
                    <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="{0:C}" />
                    <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                    <asp:BoundField DataField="Total" HeaderText="Total" DataFormatString="{0:C}" />
                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnRemove" runat="server" CssClass="btn btn-red"
                                CommandName="RemoveItem" CommandArgument='<%# Eval("ProductId") %>'>
                                Remove
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>

            <h4>Grand Total: <asp:Label ID="lblGrandTotal" runat="server"></asp:Label></h4>

            <asp:Button ID="btnCheckout" runat="server" Text="Proceed to Checkout" CssClass="btn btn-orange" OnClick="btnCheckout_Click" />

        </div>
    </form>

    <div class="footer">
        <p>&copy; 2026 Mini Daraz. All rights reserved.</p>
        <p>Simple &amp; Secure E-Commerce Web App</p>
    </div>

</body>
</html>
