<%@ Page Title="Contact Us" Language="C#" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="ECommerceApp.Contact" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Contact Us - Mini Daraz</title>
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

            <h2>Contact Us</h2>

            <div class="contact-row">
                <div class="contact-form-box">
                    <h3>Send Us a Message</h3>
                    <p style="color:#888; margin-bottom:15px; font-size:14px;">Feel free to drop us a line and we will get back to you.</p>
                    <div class="form-group">
                        <label>Name</label>
                        <input type="text" placeholder="Enter your name" />
                    </div>
                    <div class="form-group">
                        <label>Email</label>
                        <input type="email" placeholder="Enter your email" />
                    </div>
                    <div class="form-group">
                        <label>Message</label>
                        <textarea rows="4" placeholder="Write your message here..."></textarea>
                    </div>
                    <button type="button" class="btn btn-orange"
                        onclick="alert('Thank you for contacting us!')">Send Message</button>
                </div>

                <div class="contact-info-box">
                    <h3>Get In Touch</h3>
                    <h5>Our Store</h5>
                    <p>123 E-Commerce St,<br />Web City, 45678</p>
                    <h5>Phone</h5>
                    <p>+1 (555) 019-2834</p>
                    <h5>Email</h5>
                    <p><a href="mailto:support@myshop.com">support@myshop.com</a></p>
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
