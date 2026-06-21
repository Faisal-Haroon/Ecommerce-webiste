// FILE: Checkout.aspx.cs (code-behind of Checkout.aspx)

using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;

namespace ECommerceApp
{
    public partial class Checkout : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["ECommerceDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                List<CartItem> cart = Session["Cart"] as List<CartItem>;
                if (cart == null || cart.Count == 0)
                {
                    Response.Redirect("Cart.aspx");
                    return;
                }
                lblTotal.Text = cart.Sum(c => c.Total).ToString("C");
            }
        }

        protected void btnPlaceOrder_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            List<CartItem> cart = Session["Cart"] as List<CartItem>;
            if (cart == null || cart.Count == 0) return;

            decimal grandTotal = cart.Sum(c => c.Total);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                SqlTransaction tran = con.BeginTransaction();

                try
                {
                    SqlCommand orderCmd = new SqlCommand(
                        "INSERT INTO Orders (CustomerName, Address, Phone, OrderDate, TotalAmount) " +
                        "VALUES (@name, @address, @phone, @date, @total); SELECT SCOPE_IDENTITY();",
                        con, tran);
                    orderCmd.Parameters.AddWithValue("@name", txtName.Text.Trim());
                    orderCmd.Parameters.AddWithValue("@address", txtAddress.Text.Trim());
                    orderCmd.Parameters.AddWithValue("@phone", txtPhone.Text.Trim());
                    orderCmd.Parameters.AddWithValue("@date", DateTime.Now);
                    orderCmd.Parameters.AddWithValue("@total", grandTotal);

                    int orderId = Convert.ToInt32(orderCmd.ExecuteScalar());

                    foreach (var item in cart)
                    {
                        SqlCommand itemCmd = new SqlCommand(
                            "INSERT INTO OrderItems (OrderId, ProductId, ProductName, Price, Quantity) " +
                            "VALUES (@orderId, @productId, @productName, @price, @qty)",
                            con, tran);
                        itemCmd.Parameters.AddWithValue("@orderId", orderId);
                        itemCmd.Parameters.AddWithValue("@productId", item.ProductId);
                        itemCmd.Parameters.AddWithValue("@productName", item.ProductName);
                        itemCmd.Parameters.AddWithValue("@price", item.Price);
                        itemCmd.Parameters.AddWithValue("@qty", item.Quantity);
                        itemCmd.ExecuteNonQuery();
                    }

                    tran.Commit();
                }
                catch
                {
                    tran.Rollback();
                    throw;
                }
            }

            Session["Cart"] = null;
            pnlForm.Visible = false;
            lblConfirmation.Text = "Your order has been placed successfully! Thank you for shopping with us.";
            lblConfirmation.Visible = true;
        }
    }
}
